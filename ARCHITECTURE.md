# Architecture

## Layers

```
lib/
  main.dart            bootstrap: load prefs + config store, override providers
  app/                 MaterialApp, GoRouter (routes.dart), shell, theme/
  core/                errors, logging, storage, layout, utils, extensions, icons
  models/              immutable freezed models (WidgetConfig = shared contract)
  data/                catalogs (widgets, glass presets), preview sample data, migrations
  repositories/        WidgetRepository, PreferencesRepository, ThemeRepository, PurchaseRepository
  features/<f>/        application/ (Riverpod controllers) + presentation/ (screens)
  widgets/glass/       design-system components (GlassContainer, GlassCard, …)
  widgets/common/      shared UI (preview card, state views, badges)
  widgets/preview/     widget engine: frame, style scope, renderer switch, renderers/
  l10n/                ARB files + generated AppLocalizations
```

Rules: screens never touch storage directly; controllers call repositories;
repositories are injected through Riverpod providers that tests override.

## Widget engine

`WidgetDefinition` (catalog entry) → `createConfig()` → `WidgetConfig` (the user's
design) → `WidgetPreview` renders it:

1. Lays content out on the size's fixed **reference canvas** (`WidgetSize.referenceSize`)
   and scales it to fit, so previews look identical everywhere.
2. `GlassWidgetFrame` paints the glass from `GlassStyle`. Real backdrop blur only at
   `PreviewQuality.full` (editor/details); grids use `lite` (cheap, and matches
   Android, whose launchers can't blur wallpaper).
3. `WidgetStyleScope` resolves fonts and colors once; renderers only describe layout.
4. `WidgetRenderer` is an exhaustive `switch` over `WidgetType`: a new type won't
   compile until it has a renderer.

Previews use `PreviewData.sample`, never real device data, so browsing and editing
need no permissions and no network.

## Shared configuration contract

`WidgetConfig.toJson()` is the exact document native widgets will read:

```json
{
  "schemaVersion": 1,
  "id": "9f2c…", "widgetId": "clock_minimal_digital",
  "type": "digitalClock", "size": "small", "name": "Minimal Digital",
  "glass": { "tint": "#FFFFFFFF", "opacity": 0.16, "blur": 20, "borderEnabled": true,
             "borderOpacity": 0.22, "borderWidth": 1, "cornerRadius": 24,
             "shadowEnabled": true, "shadowOpacity": 0.18,
             "gradientEnabled": false, "gradientColor": "#FF8B6CFF" },
  "colors": { "text": "#FFFFFFFF", "secondaryText": "#B3FFFFFF", "accent": "#FF8B6CFF" },
  "typography": { "font": "system", "weight": "light", "scale": 1.0 },
  "layout": { "alignment": "center", "padding": 16, "iconStyle": "outlined", "style": "compact" },
  "options": { "kind": "clock", "timeFormat": "system", "showSeconds": false,
               "showDate": false, "timeZones": ["Europe/London", "Asia/Tokyo"] },
  "updatedAt": "2026-11-26T14:33:00.000Z"
}
```

Colors are `#AARRGGBB`; enums are serialized by name (never rename a value);
`updatedAt` is always written in UTC with `Z` (`UtcDateTimeConverter`). Older
offset-less values are still read as local time. Every
style field has a default, so documents written before a field existed still load.

## Persistence

| Data | Where |
|---|---|
| Saved designs | `<app support>/widget_configs.json` via `FileDocumentStore` (atomic temp-write + rename) |
| Onboarding, favorites, recents, theme mode, accent, default glass preset | `shared_preferences` |
| Premium entitlement (`premium_entitled`), cached from the store | `shared_preferences` |
| Diagnostics log (last 50 warnings and errors, at most 30 days) | `<app support>/diagnostics.json` via `FileDocumentStore` |

No secrets are stored, so `flutter_secure_storage` isn't a dependency yet.

## Schema migrations

`WidgetConfigMigrator` upgrades raw JSON one version at a time (`steps[n]` turns
vN into vN+1). When `LocalWidgetRepository` migrates anything, it first backs up the
file (`*.pre-migration-vN.bak`). A document it can't read (corrupt, or from a newer app
version) is **kept unchanged on disk** and counted in the Installed screen. It's never
silently dropped.

To change the schema: bump `kWidgetConfigSchemaVersion`, add a step to
`WidgetConfigMigrator.productionSteps`, add a test in
`test/data/widget_config_migrator_test.dart`, and update the native readers.

## Native widgets bridge

`NativeWidgetRepository` (Dart) hides the platform: `AndroidWidgetRepository` uses the
method channel `com.qurat.glassform/widgets` (`syncDesigns`, `placedWidgets`,
`canRequestPin`, `requestPin`). Kotlin `FlutterWidgetBridge` and Swift `WidgetBridge`
implement it; iOS answers `canRequestPin` with false. `UnsupportedWidgetRepository` is
used on web and desktop. `nativeWidgetSyncProvider`, watched by the app root, re-sends saved designs
after every change. Only designs a native widget can render are shared, as
`{"schemaVersion": 1, "designs": {id: WidgetConfig}}`. The channel is a custom one,
not `home_widget`: it avoids a third-party dependency and the Glance/WorkManager
libraries it pulls in. See WIDGETS.md for the Kotlin side.

## Networking

Only the native weather widgets use the network (see DEVELOPMENT.md → Network
requests). The Flutter app has no HTTP client and no `dio` dependency; previews use
sample data. This keeps the privacy story simple: the app can be audited as offline.

## Localization

- **Flutter**: gen-l10n with ARB files in `lib/l10n` (`app_en.arb` is the template).
  Widgets use `context.l10n`. Code without a `BuildContext` (search, default design
  names) uses `l10nProvider`, which follows the device locale through
  `AppLocaleController` (a `WidgetsBindingObserver`, resolved like `MaterialApp`).
- **Catalog data** keeps stable English `name`/`description` fields. The UI shows
  `definition.localizedName(l10n)` and `localizedDescription(l10n)` from
  `core/extensions/catalog_l10n.dart`, and glass styles use `preset.localizedName`.
  Search matches both the localized and the English text.
- **Previews**: `PreviewEnvironment.dataOf(context)` returns the sample data in the
  current language (city, events, quote, note), with day names from `intl`. Tests can
  pin data instead.
- **Dates and numbers** come from `intl` locale patterns (`DateFormat.yMMMMd`, etc.),
  never fixed English orders, so Arabic gets Arabic digits and punctuation.
- **Right to left**: layouts use `EdgeInsetsDirectional`, `AlignmentDirectional` and
  `PositionedDirectional`. A design's start/end alignment follows the reading
  direction, as native widgets do.
- **Android widgets**: `res/values-<lang>/widget_strings.xml` and
  `android:supportsRtl="true"`. Canvas-drawn widgets (weather, calendar, battery) draw
  on a `DirectionalCanvas`. In RTL it mirrors the canvas and flips each text run back,
  so the layout mirrors and the text stays readable. Photo bitmaps are never mirrored.
- **iOS widgets**: String Catalogs. `GlassformWidgets/Localizable.xcstrings` holds the
  widget text and intent titles, and the `InfoPlist.xcstrings` files (app and
  extension) hold the permission prompts. Helpers that return `String` use
  `String(localized:)`. `CFBundleLocalizations` lists the languages.

## Accessibility

- **Custom controls** (`GlassButton`, `GlassChip`, nav items, swatches) wrap their
  `InkWell` in `Semantics(excludeSemantics: true)` for a clean label. That also drops
  the `InkWell`'s tap action, so each wrapper passes `onTap` to `Semantics` as well.
  Without it, screen readers find the control but can't press it. Tests activate
  controls through semantics (`_semanticTap`) to guard this.
- **Text size**: `HeadlineCappedTextScaler` (applied in `app.dart`) passes the system
  scale through for body text and caps text of 24 pt or more at 2× (iOS scales its large
  titles less too). Rows that pair a label with an action or badge use `Wrap`, so they
  reflow instead of breaking words. At accessibility sizes the bottom bar shows icons
  only, with labels kept in semantics.
- **Motion**: `ReducedMotion` swaps page transitions for a cross-fade when the system
  asks to reduce motion. Trade-off: no iOS edge swipe-back in that mode (Back buttons
  remain).
- **Color**: swatches are announced by name ("Text: White"), never by hex.
- **Native widgets**: Android bitmap widgets set content descriptions that mirror what
  is drawn (weather summary; calendar date and next events; battery level and charging).
  iOS groups icon and text into one element named after the condition, reads forecast
  days as "Monday, Sunny, 24°", and hides decorative symbols.

## Performance

- **Previews**: lists use `PreviewQuality.lite` (no `BackdropFilter`); blur is drawn only
  in the editor, details and onboarding. Each `WidgetPreview` is a `RepaintBoundary`,
  so a ticking clock or blurred pane repaints only itself. `LiveTime` wakes once per
  minute (once per second only when a design shows seconds), aligned to the boundary.
- **Photos** decode at tile size × device pixel ratio (`cacheWidth`, 64–1080 px). A
  collage tile uses about 240 px instead of the full 1080 px copy.
- **Startup**: `SharedPreferences` and the support directory load in parallel. The
  diagnostics log loads without blocking the first frame.
- **Native sync**: `syncDesigns` runs on launch and after every change, but native code
  compares the document with the stored one. If it's unchanged, Android skips
  re-rendering every widget bitmap (and the photo decoding and calendar queries behind
  them). iOS reloads only the battery timeline, for its fresh snapshot, instead of all of
  them, which also spares WidgetKit's reload budget.
- **Android bitmaps** are capped at 720 px per side (about 2 MB for a large widget),
  well under the RemoteViews bitmap memory limit.
- **Release size** (arm64 APK, measured): 21 MB uncompressed. That's Flutter engine
  11.2 MB, app code 7.4 MB, and dex 1.4 MB (Kotlin plus Play Billing). Store downloads
  are compressed and split per device. `--split-debug-info` (Phase 17) trims the app
  code further. R8 shrinking is on; all manifest entry points survive it (checked in
  the dex).

## State (Riverpod 3)

Granular providers: `catalogProvider`, `galleryFilterProvider`, `favoritesProvider`,
`recentsProvider`, `appearanceProvider`, `savedConfigsProvider` (async),
`premiumProvider` (async), `widgetEditorProvider(EditorSession)` (auto-dispose family).

## Decisions

- **JSON documents instead of Hive/Isar/Drift**: the native contract is already JSON;
  Hive and Isar are poorly maintained; Drift adds native SQLite and codegen for no gain
  at this scale. `DocumentStore` hides storage, so moving to Drift later is easy.
- **No analytics or crash reporting (Phase 12)**: the privacy requirements rule out any
  service that transmits data. In its place:
  - `AppLogger` writes to the console and, through `AppLogger.sink`, to `DiagnosticsLog`
    (`lib/core/diagnostics`). The log keeps warnings and errors only.
  - `main.dart` routes `FlutterError.onError` and `PlatformDispatcher.onError` there.
  - Before anything is stored, `scrubDiagnosticText` removes quoted text (user notes,
    event titles), decimal numbers (coordinates), URL queries, paths, emails and
    token-like strings. It keeps the first line, at most 240 characters.
  - `ownFrames` keeps only `package:glassform` frames as `member (file:line)`.
  - The user sees the log under Settings → Diagnostics and may copy it to the clipboard
    to share it however they choose. Clear and Reset app data erase it.
  - Not covered: native crashes in the widget extensions or Kotlin code. Those only
    reach the developer through the platforms' own crash reports, which the user
    opts into in the OS settings (iOS "Share with App Developers", Android usage &
    diagnostics), and which Glassform adds no code for.
- **Purchases**: `PurchaseRepository` interface. `StorePurchaseRepository` (Android, iOS)
  talks to the stores through `StoreGateway`, a thin wrapper over the official
  `in_app_purchase` plugin, so the logic is unit-tested with a fake store.
  `MockPurchaseRepository` is used elsewhere: by default it offers nothing, and only
  tests enable its instant purchase. There's no dev unlock in the app.
  - One non-consumable product, `glassform_premium`. `purchased` and `restored` grant
    Premium. Every purchase is completed (`completePurchase`), as both stores require.
  - The entitlement is cached on the device and read without contacting the store.
    `premiumProvider` (watched app-wide) reads only that cache. The store offer lives
    in `premiumOfferProvider`, which only the Premium page watches. The purchase
    stream subscription is lazy too: it starts on the first offer, buy or restore.
    Unfinished transactions are re-delivered then. Restore is never automatic, because on iOS it can show an Apple ID prompt.
  - Pending payments (e.g. Ask to Buy) unlock later through `entitlementChanges`.
  - **No server-side receipt validation**: it would need a backend that sees purchase
    tokens. The trade-off is that a modified device could fake the cached flag. That
    is acceptable for a cosmetic unlock.
  - Refunds aren't revoked automatically. That would need either a server or
    re-checking the store at launch (an Apple ID prompt on iOS), so it's deferred.
- **Generic fonts** (system / serif / mono) map to native font families, so no font files ship.
