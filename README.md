<p align="center">
  <img src="tool/icon/icon_1024.png" width="120" alt="Glassform app icon" />
</p>

<h1 align="center">Glassform</h1>

<p align="center">
  <b>Design beautiful glassmorphism widgets for your Home Screen.</b><br/>
  Frosted glass, your colors, your fonts. On Android and iOS.<br/>
  No ads. No tracking. No account. Works offline.
</p>

<p align="center">
  <img alt="Flutter" src="https://img.shields.io/badge/Flutter-3.47-02569B?logo=flutter" />
  <img alt="Platforms" src="https://img.shields.io/badge/platforms-Android%20%7C%20iOS-6E56CF" />
  <img alt="Languages" src="https://img.shields.io/badge/languages-EN%20%C2%B7%20ES%20%C2%B7%20DE%20%C2%B7%20FR%20%C2%B7%20AR-8B6CFF" />
  <img alt="Privacy" src="https://img.shields.io/badge/ads%20%26%20tracking-none-2EA44F" />
</p>

---

Glassform is a widget studio. Pick a widget from a gallery of 35 designs, make it
yours with live controls for glass, color, typography and layout, then put it on your
Home Screen. The Home Screen widgets are **native**: Kotlin on Android, SwiftUI /
WidgetKit on iOS. They're drawn from the same design you made in the app.

## Screenshots

| Home | Explore | Details | Editor |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/home.jpg" width="200"/> | <img src="docs/screenshots/explore.jpg" width="200"/> | <img src="docs/screenshots/details.jpg" width="200"/> | <img src="docs/screenshots/editor.jpg" width="200"/> |

| Colors | Themes | Your designs | Privacy |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/editor_colors.jpg" width="200"/> | <img src="docs/screenshots/themes.jpg" width="200"/> | <img src="docs/screenshots/installed.jpg" width="200"/> | <img src="docs/screenshots/privacy.jpg" width="200"/> |

| Dark mode | Arabic (right to left) | Onboarding | On an Android Home Screen |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/home_dark.jpg" width="200"/> | <img src="docs/screenshots/home_arabic.jpg" width="200"/> | <img src="docs/screenshots/onboarding.jpg" width="200"/> | <img src="docs/screenshots/android_home_widgets.jpg" width="200"/> |

## Features

### Widget gallery
- **35 widget designs** in 10 categories: Clock, Weather, Calendar, Battery, Photo,
  Quote, Music, Fitness, System and Utility.
- Small, medium and large sizes, previewed live with the real time and date.
- Search, category filters, favorites and recently viewed.

### Live editor
- **Glass:** opacity, blur, corner radius, border, shadow, tint and gradient.
- **7 glass styles:** Frost, Clear, Smoke, Milk, plus Premium Aurora, Ember and
  Lagoon.
- **Colors:** text, secondary text, accent and tint, from named swatches.
- **Typography:** system, serif or mono fonts, four weights, and text size.
- **Layout:** alignment, density (compact, standard, detailed) and padding.
- **Widget-specific options:** 12/24-hour clock and seconds; temperature unit and
  forecast; calendar view (today, month or agenda); single photo or collage;
  countdown date; notes; and more.
- Unsaved-change protection, reset to defaults, and many designs per widget.

### Real Home Screen widgets
- **Clock, Date and Time, Battery, Weather, Calendar and Photo** as native widgets on
  **Android** (including Samsung One UI) and **iOS** (Home Screen, plus Lock Screen
  for clock, date and battery).
- On Android, add a widget straight from the app, or from the launcher's widget picker
  with a "Choose a design" screen. Switch a placed widget's design from the app at any
  time.
- **Frosted glass on any wallpaper:** Android widgets pick up your wallpaper's colors
  so they look like blurred glass and stay readable.
- **Live data, privately:**
  - Battery level and charging state.
  - Today's date, the month, or your next calendar events (only if you allow it).
  - Your own photos, from the system picker, with location data stripped.
  - Weather from MET Norway for a city you choose.

### Made for everyone
- **5 languages:** English, Spanish, German, French and Arabic, with full
  right-to-left layout.
- **Accessible:**
  - Every control works with VoiceOver and TalkBack, with 48 dp touch targets.
  - Text meets WCAG contrast with every accent color.
  - Layouts adapt up to the largest system text size.
  - Reduce Motion is respected.
- Light, dark and system themes, with 7 accent colors.

### Premium (optional, one-time)
Every free widget stays free. A one-time Premium unlock through the App Store or Google
Play adds premium widgets and glass styles. There's no subscription and no account.

## Privacy

Glassform is built to work entirely on your device.

| | |
|---|---|
| Ads, analytics, tracking | **None.** No advertising, analytics or crash-reporting SDKs, and no advertising IDs. |
| Account | **None.** Nothing to sign up for. |
| Your designs and settings | Stored **only on your device**. Erase everything from Settings at any time. |
| Network | **Only weather:** the chosen city's public coordinates, rounded to about 1 km, go to MET Norway, at most about once an hour. |
| Permissions | **Calendar only, and only when you ask for events.** Photos use the system picker (no permission); weather uses a city, not your location. |
| Errors | Noted in a small **on-device** log (Settings → Diagnostics) that you can view, copy or clear. Never sent. |

The full policy is in [PRIVACY_POLICY.md](PRIVACY_POLICY.md).

## Tech

| Area | Stack |
|---|---|
| App | Flutter 3.47 / Dart 3.13, Riverpod 3, go_router, freezed + json_serializable, gen-l10n |
| Android widgets | Kotlin, RemoteViews, `TextClock`, canvas-rendered glass, adaptive icon |
| iOS widgets | SwiftUI + WidgetKit, App Intents (design picker), App Group, EventKit |
| Shared contract | Versioned JSON design documents, checked by both Dart and Kotlin tests |
| Purchases | Official `in_app_purchase` plugin (StoreKit / Play Billing), no server |
| Quality | 300+ Flutter tests (unit, widget, golden, accessibility, localization, contract), 38 Kotlin tests, an end-to-end integration test, and CI on every push |

## Getting started

| Tool | Version used |
|---|---|
| Flutter | 3.47.0 (stable) |
| Xcode | 27 (iOS 17.0+) |
| Android | compile SDK 37, min SDK 26, JDK 17 |

```bash
git clone https://github.com/Sameer348/Glassmorphism-Widget.git
cd Glassmorphism-Widget
flutter pub get
flutter run
```

Home Screen widgets on iOS need an Apple developer team and the App Group
`group.com.qurat.glassform` on both the app and the widget extension. See
[DEVELOPMENT.md](DEVELOPMENT.md#ios-signing-and-the-app-group).

## Testing

```bash
flutter analyze
flutter test                                       # unit, widget, accessibility, l10n, contract, goldens
(cd android && ./gradlew :app:testDebugUnitTest)   # Kotlin, incl. the shared JSON contract
flutter test integration_test -d <device>          # end to end on a simulator or phone
```

CI ([.github/workflows/ci.yml](.github/workflows/ci.yml)) runs formatting, analysis,
all tests and the Android and iOS builds on every push.

## Project structure

```
lib/
  app/            app shell, router, theme, locale
  core/           errors, logging, diagnostics, storage, utilities
  data/           widget catalog, glass presets, cities, migrations
  models/         widget config, styles, options (freezed)
  repositories/   storage, native widget bridge, purchases, photos
  features/       home, gallery, details, editor, installed, themes, premium, settings
  widgets/        glass components and the live preview renderers
android/app/src/main/kotlin/…/widgets/   native Android widgets
ios/GlassformWidgets/                    WidgetKit extension
test/  integration_test/  tool/icon/
```

## Documentation

- [ARCHITECTURE.md](ARCHITECTURE.md): layers, state, persistence, localization,
  accessibility, performance
- [WIDGETS.md](WIDGETS.md): adding widgets, native rendering, platform limits
- [DEVELOPMENT.md](DEVELOPMENT.md): conventions, testing, privacy checklist, device
  test log
- [RELEASE.md](RELEASE.md): release checklist, build commands, store privacy answers

## Status

Feature-complete. The app is tested on the iOS simulator and on a Samsung Galaxy S10
(Android 12). Before store release, see the open items in [RELEASE.md](RELEASE.md):
MET Norway contact, signing, store products, a published privacy policy and a
translation review.

---

<sub>Glassform is an original app. Weather data from
<a href="https://api.met.no">MET Norway</a> (CC BY 4.0).</sub>
