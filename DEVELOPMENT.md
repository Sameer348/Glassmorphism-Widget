# Development

## Workflow

```bash
flutter pub get && dart run build_runner build
dart format lib test && flutter analyze && flutter test
flutter build apk --debug
flutter build ios --simulator --debug

# Kotlin unit tests (needs JDK 17+, e.g. Android Studio's bundled JBR)
cd android && JAVA_HOME="/Applications/Android Studio.app/Contents/jbr/Contents/Home" \
  ./gradlew :app:testDebugUnitTest
```

Strict analysis is on (`strict-casts`, `strict-inference`, `strict-raw-types`, extra
lints). Generated files (`*.g.dart`, `*.freezed.dart`, `l10n/app_localizations*.dart`)
are committed so the project builds without running codegen first.

## iOS signing and the App Group

Simulator builds need no signing setup. Before running on a device or shipping:

1. Set your Apple Team in Xcode for both **Runner** and **GlassformWidgets**.
2. Register the App Group `group.com.qurat.glassform`, or rename it in
   `Runner/Runner.entitlements`, `GlassformWidgets/GlassformWidgets.entitlements`,
   `WidgetBridge.appGroup` and `WidgetSharedData.appGroup`, all together.
3. Bundle ids: app `com.qurat.glassform`, extension `com.qurat.glassform.GlassformWidgets`.

The extension takes its version from `FLUTTER_BUILD_NAME` / `FLUTTER_BUILD_NUMBER`
(via `Generated.xcconfig`), so it always matches the app.

## Conventions

- Screens: loading, empty, error and content states (`widgets/common/state_views.dart`).
- No user-facing strings in widgets; add them to every ARB file (see Localization).
- No magic route strings; use `app/routes.dart`.
- No hardcoded surface values; read `GlassTheme.of(context)`.
- Respect reduced motion (`MediaQuery.disableAnimationsOf`) and high contrast
  (glass gets stronger automatically).
- Backdrop blur is opt-in; never put it in scrolling grids.

## Localization

Languages: English (template), Spanish, German, French, Arabic (RTL).

- **New app string**: add it to `lib/l10n/app_en.arb` (with `@key` placeholder
  metadata if it has any) and to every `app_<lang>.arb`, then run `flutter gen-l10n`.
  `build/untranslated_messages.json` (set in `l10n.yaml`) must be `{}`.
- **New catalog widget or glass style**: add `catalog<Id>Name` / `catalog<Id>Description`
  (or `glassStyle<Id>`) keys and a switch arm in `core/extensions/catalog_l10n.dart`.
  `test/l10n/localization_test.dart` fails if one is missing.
- **Native widget text**: Android, `res/values*/widget_strings.xml`. iOS, add the key
  to `ios/GlassformWidgets/Localizable.xcstrings`. SwiftUI `Text("…")` and widget
  names localize automatically; plain `String`s need `String(localized:)`.
- **New language**: add `app_<lang>.arb`, `res/values-<lang>/`, the language in the
  three `.xcstrings` files, `CFBundleLocalizations` in `ios/Runner/Info.plist`, and the
  project's known regions. Update the expected set in the localization test.
- Never build dates from fixed patterns like `'d MMMM'`; use the `intl` skeletons.
- Test a language on the simulator without changing device settings:
  `xcrun simctl launch booted com.qurat.glassform -AppleLanguages "(ar)" -AppleLocale ar_SA`.
- `test/l10n/localization_test.dart` covers translated catalog text, every preview in
  German and Arabic at large text, the main screens on a small phone in every
  language, and RTL layout.
- Translations were written for this release without a native-speaker review. Get
  them reviewed (especially Arabic plurals) before shipping.

## Accessibility

- New tappable custom widget? If it uses `Semantics(excludeSemantics: true)`, give
  that `Semantics` the same `onTap`. Add it to the "custom controls expose their tap
  action" test.
- Touch targets ≥ 48 dp; text contrast ≥ 4.5:1 (3:1 for large text). Labels describe
  purpose ("Text: White", "Opacity, 16%"), not appearance or hex values.
- Never put a label and an action in a `Row` that can't reflow; use `Wrap`.
- `test/a11y/accessibility_test.dart` checks every screen and editor tab against the
  tap-target, label and contrast guidelines (both themes), renders every screen at 2×
  and 3.1× text, and checks the specific semantics above. A word broken in the middle
  doesn't fail a test, so also look at new screens in the simulator at the largest size:
  `xcrun simctl ui booted content_size accessibility-extra-extra-extra-large`
  (reset with `content_size large`).
- Manual checks before release: VoiceOver and TalkBack pass through onboarding,
  creating and saving a design, and Premium; Reduce Motion; Bold Text; Home Screen
  widgets read aloud on both platforms.
- Known limits: catalog card titles truncate at the largest sizes (the full name is
  announced and shown on the details screen). Widget previews keep their designed type
  size because they show what the Home Screen widget will look like.

## Performance

- Don't use `PreviewQuality.full` (blur) in scrolling lists.
- Size image decodes to their display size (`cacheWidth`); never decode full photos for
  thumbnails.
- Native widget work must be idempotent: skip re-rendering when nothing changed.
- Profile on a real device in profile mode (`flutter run --profile`), DevTools →
  Performance, scrolling Explore and editing with the blur preview. Not done yet: no
  physical device or emulator run so far.
- `test/performance/performance_test.dart` guards the preview repaint boundary and the
  photo decode size.

## Testing

| Layer | Where | What it guards |
|---|---|---|
| Unit | `test/models`, `test/data`, `test/repositories`, `test/application`, `test/core` | Models, migrations, catalog, repositories, controllers, diagnostics, purchases |
| Widget | `test/widgets` | Screens and flows. Every editor control changes the design (`options_editor_test`, `editor_sections_test`). Add to Home Screen, reset, pickers |
| Render matrix | `test/widgets/catalog_render_test.dart` | Every catalog widget in every size, density and text scale, both themes, with no overflow |
| Goldens | `test/goldens` | Pixel output of core components (macOS rendering) |
| Accessibility | `test/a11y` | Tap targets, labels, contrast (incl. every accent), 2× and 3.1× text, semantic taps, Reduce Motion |
| Localization | `test/l10n` | Every language complete; previews and screens fit in German and Arabic (RTL) |
| Performance | `test/performance` | Preview repaint boundary, photo decode size |
| Native bridge | `test/repositories/channel_widget_repository_test.dart` | Method names, payloads and result mapping, against a mocked channel |
| **Contract** | `test/contract` + `DesignsContractTest.kt` | The widget JSON in `test/fixtures/contract/designs_v1.json`: Dart must produce it byte for byte and Kotlin must parse it |
| Kotlin | `android/app/src/test` | Design parser, sizing, weather parsing and description, clock text length, frosted glass |
| End to end | `integration_test/app_flow_test.dart` | Real app on a simulator or phone: onboarding, search, customize, save, Installed, delete |

- **Contract changes:** update the Dart model, the Kotlin parser and the Swift parser,
  then regenerate the fixture with `UPDATE_CONTRACT=1 flutter test test/contract`.
  There's no Swift unit test target yet, so check the iOS parser in the simulator.
- **Coverage** (`flutter test --coverage`): 74% of lines before Phase 16. Generated
  files are excluded from the target. Coverage is a guide, not a gate: the
  generic "every control changes the design" tests matter more than the number.
- **Mutation checks:** for the regression tests added in Phases 14–16, I broke the code
  on purpose and confirmed the test fails, so they aren't tests that always pass.

## Device test log

**2026-11-27, Samsung Galaxy S10 (SM-G973U), Android 12 / API 31, release APK (R8 on):**

- Passed:
  - Launch with no crash.
  - Full onboarding.
  - Home, details and editor.
  - Swatch change, then save.
  - In-app "Add to Home Screen": the launcher's pin dialog appears and the widget lands
    with the saved design (`PinResultReceiver`).
  - Installed lists the placed widget, and "Change" switches its design live on the home
    screen.
  - Premium reaches Google Play Billing. The product lookup returns code 12 because the
    app isn't on Play, and the screen shows the unavailable state.
  - Restore reports "No purchases".
  - The calendar widget (Today view) renders, and TalkBack reads its date.
  - Screen-reader labels come through to Android accessibility.
- Fixed from this run:
  - The clock widget hid "PM". Its size was computed from the pattern length (`h:mm a`,
    6 characters), not the rendered text ("12:58 PM", 8), so the text wrapped and
    `maxLines=1` hid the second line. It now measures sample times in the device
    locale (`WidgetText.renderedLength`, Kotlin test).
  - Restore waited out its 15 s timeout when nothing was owned. It now finishes when the
    store reports its (empty) batch.
  - The Installed cards were read twice by screen readers.
- Not tested on the device, by choice (it's a personal phone): granting calendar
  access, the photo picker, and a live weather fetch (MET also needs the real
  User-Agent contact first).
- Found for release prep: the launcher icon is still Flutter's default.

**Second pass, same device:**

- Passed:
  - Favorites, Explore search and category filter.
  - Theme switching (System, Light, Dark) and accents.
  - Adding a widget from Samsung's own widget picker: the "Choose a design" configure
    screen opens.
  - Battery widget with live level and charging state, including resize to medium.
  - Calendar Month view drawn natively.
  - Weather widget for a chosen city: MET rejects the placeholder User-Agent and the
    widget shows "Weather unavailable right now", with no crash.
  - Deleting a design that is on the home screen: the confirmation warns, and the widget
    falls back to its default look.
- Fixed from this pass:
  - In Light theme the status-bar icons stayed white (Flutter guesses "dark" for
    transparent app bars). The overlay style is now set explicitly from the theme.
  - A selected card was unreadable with the Red accent. It now uses `primaryContainer`,
    with a direct WCAG contrast test for every accent in both themes. (The screen-level
    contrast guideline missed this; that was confirmed by reverting the fix.)
  - TalkBack read "Updating…" while the weather widget showed "unavailable". The
    description now gets the same `failed` flag as the drawing (Kotlin test).

## Privacy checklist (every release)

- [ ] No advertising, analytics, attribution, crash-reporting or tracking SDKs in `pubspec.lock`.
- [ ] Every new dependency reviewed for telemetry and network use.
- [ ] Every network request documented in "Network requests" below.
- [ ] `WeatherService.USER_AGENT` (Kotlin) and `WeatherService.userAgent` (Swift)
      carry a real developer contact. **MET Norway answers 403 to the placeholder.**
- [ ] Logs contain no location, calendar, photo, health, contact or credential data.
      Log ids and error types; `scrubDiagnosticText` is a safety net, not a licence.
- [ ] The diagnostics log is still local-only (no code reads `diagnostics.json` except
      `DiagnosticsLog`, and nothing sends it).
- [ ] Store declarations: the app itself collects no crash or diagnostic data. Check
      the stores' current guidance on OS-level crash reports before each submission.
- [ ] Privacy screen wording (`privacy*` keys in the ARB) still matches behavior.
- [ ] Store privacy declarations checked against the actual release build.

Current runtime dependencies: flutter_riverpod, go_router, freezed_annotation,
json_annotation, path_provider, shared_preferences, intl, flutter_localizations,
image_picker, in_app_purchase. None of them collect analytics or make network requests
of their own, except `in_app_purchase`, which talks to the platform store (see below). The Android widget layer adds
no dependencies at all (test-only: JUnit, org.json) and needs no permissions: battery
state comes from the sticky system broadcast.

## Permissions

| Permission | Platform | Asked when | Used for |
|---|---|---|---|
| Internet | Android (install-time) | never asked | Weather widgets only |
| Billing, network state | Android (install-time, added by Play Billing) | never asked | Buying and restoring Premium |
| Calendar (`READ_CALENDAR` / EventKit full access) | both | The user taps *Allow calendar access* in a calendar design set to Agenda, after an explanation | Showing upcoming events in the widget |
| Photo library | none | never | The system picker hands over only the chosen photos |
| Location, health, contacts, notifications | none | never | Not used |

`NSPhotoLibraryUsageDescription` is still in `Info.plist`, because `image_picker` links
Photos APIs and App Review expects the key. With PHPicker and
`requestFullMetadata: false`, the prompt never appears.

Dependency review, `in_app_purchase` (flutter.dev, official): it wraps StoreKit on iOS
and Google Play Billing Library 9.1 on Android. It has no analytics. On Android the
billing library adds `com.android.vending.BILLING` and `ACCESS_NETWORK_STATE`, and
no advertising-ID permission (checked in the merged manifest). The store's own data
handling is covered by Apple's and Google's privacy policies.

Dependency review, `image_picker` (flutter.dev): no analytics or network code, and it
doesn't upload anything. On the web it would pull `http`, which isn't used on mobile.

## Purchases

- Product: non-consumable `glassform_premium`. Create it with the same id in App Store
  Connect and Play Console. Local test price: $4.99.
- **iOS, local testing**: open `ios/Runner.xcworkspace` in Xcode and press Run. The
  Runner scheme points at `ios/Glassform.storekit`. Launches from `flutter run` or
  `simctl` don't use that file, so the Premium page shows "store isn't available".
  That state is the expected result, not a bug.
- **Android testing**: Play Billing only answers for an app uploaded to a Play Console
  testing track, installed by a license tester. A debug build launched locally shows
  the unavailable state.
- Tests: `test/application/premium_test.dart` covers purchased, restored, cancelled,
  error and pending results, caching, and late completion of a pending purchase,
  using `FakeStoreGateway`.

## Network requests

Glassform makes one kind of network request of its own: the native weather widgets,
which must refresh while the app is closed. The Flutter app makes none itself. Store
traffic for purchases goes through the operating system's App Store / Google Play
services, not through Glassform. Glassform's own store requests (product price, buy,
restore, and the purchase-update listener) start only when a free user opens the
Premium page, buys or restores. Caveat on iOS: the `in_app_purchase_storekit` plugin
touches `SKPaymentQueue.default()` when it registers at launch. That starts the
system's StoreKit service (`storekitd`: storefront and queue checks) whether or not
the Premium page is opened, and it can't be deferred without forking the plugin.
The Privacy screen says so. Glassform receives only the product price and whether
Premium is owned, never payment details or the store account.

| Question | Weather forecast (MET Norway `locationforecast/2.0/compact`) |
|---|---|
| Why necessary? | Live weather can't be computed on the device. |
| What is sent? | The chosen **city's** latitude/longitude, rounded to 2 decimals (about 1 km), plus a User-Agent naming the app and the developer contact (MET's terms require it). No user or device identifiers, no cookies (iOS uses an ephemeral session; Android sends no cookie store). Coordinates come from Glassform's built-in city list, never from device location. |
| What is returned? | A public forecast: temperatures and condition codes. |
| Possible without networking? | No. Everything else in the app works offline. |
| Cached? | Yes, per place: Android in app-private SharedPreferences, iOS in the App Group. Not re-requested before MET's `Expires` time and at least 1 hour; `If-Modified-Since` is used. Failures keep the cached data. |
| Identifies the user? | No. Many users share the same city coordinates. |

The User-Agent is `Glassform/1.0 (+<contact>)`. **TODO before release:** replace the
placeholder contact in both `WeatherService` files. MET rejects `example.com`.

Attribution: MET data is CC BY 4.0. It's credited in About, Licenses
(`LicenseRegistry` in `main.dart`), the weather editor and the Privacy screen.

## Roadmap

Phase 2–6 polish → **7** Android widgets (Glance; digital clock, date + clock, battery
first) → **8** iOS WidgetKit (App Group) → **9** data providers (weather, calendar,
photos) → **10** installed-widget tracking → **11** real purchases → **13** more
languages → **14–17** accessibility, performance, testing and release prep.
