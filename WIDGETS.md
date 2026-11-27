# Widgets

## Add a widget design (same type, new look)

Add one `WidgetDefinition` to `lib/data/widget_catalog.dart`. Pick a permanent `id`,
its sizes (first = default), and any `glass`, `typography`, `layout`, `options`
overrides. That's all. The catalog and render-matrix tests check it automatically.

## Add a new widget type

1. Add a value to `WidgetType` (`lib/models/widget_type.dart`). Never rename existing values.
2. Choose its options family in `WidgetOptions.defaultsFor` (or add a new
   `@FreezedUnionValue` family, then run `dart run build_runner build` and add its
   controls to `OptionsEditor`).
3. Write a renderer in `lib/widgets/preview/renderers/` and add it to the switch in
   `widget_renderer.dart`. In columns, use `FlexText` for text so large text scales
   shrink instead of overflowing.
4. Add a catalog entry, its localized name/description keys in every ARB file and
   `core/extensions/catalog_l10n.dart`, and any new strings (DEVELOPMENT.md →
   Localization).
5. Run `flutter test`. `catalog_render_test.dart` renders every widget in every size,
   density, text scale and theme.
6. Native (Phases 7–8): add the Android Glance composable and the iOS SwiftUI view that
   read the same JSON (see the contract in ARCHITECTURE.md).

## Android native widgets (Phase 7)

| Widget (launcher name) | Kotlin provider | Renders designs of type | Refresh |
|---|---|---|---|
| Glass Clock | `widgets/clock/DigitalClockWidget` | `digitalClock`, `clock` | none: `TextClock` self-updates |
| Glass Date and Time | `widgets/clock/DateClockWidget` | `date` | none: `TextClock` self-updates |
| Glass Battery | `widgets/battery/BatteryWidget` | `battery` | system, every 30 min (`updatePeriodMillis`) + on every design sync |

How it fits together:

```
Flutter save/delete ─▶ savedConfigsProvider ─▶ nativeWidgetSyncProvider
   ─▶ MethodChannel "com.qurat.glassform/widgets" (syncDesigns)
   ─▶ WidgetDataStore (app-private SharedPreferences "glassform_widgets")
   ─▶ WidgetUpdateManager.updateAll ─▶ BaseGlassWidget.update(id)
         resolve design for instance ─▶ WidgetSizing ─▶ RemoteViews
```

- **Which design a widget shows:** each placed widget stores `instance_<appWidgetId> → designId`.
  The link is set by the pin callback (`PinResultReceiver`) when added from the app, or
  by `WidgetConfigureActivity` when added from the launcher (Android 12+: optional and
  reconfigurable). With no link, or when the design was deleted, the widget uses the
  kind's default look (`WidgetKind.defaultDesign`, which mirrors the catalog).
- **Glass:** `GlassRenderer` draws the same gradient and border formula as Flutter's
  lite preview into a bitmap (capped at 720 px). Launchers can't blur wallpaper and
  shadows are the launcher's job, so neither is drawn.
- **Text:** clocks are `TextClock`s (one tiny layout per typeface, since RemoteViews
  can't change a typeface). Battery content is drawn into the bitmap with
  `WidgetTypefaces`.
- **Size:** `WidgetSizing` reads the launcher's actual size, picks the
  small/medium/large reference canvas by shape, and scales by `fit`, the same idea as
  the Flutter preview.
- **Why RemoteViews and not Glance:** Glance can't host `TextClock`, which these
  widgets need for zero-refresh timekeeping. RemoteViews also keeps Compose out of the
  APK. Glance remains an option for future data widgets.
- **Schema:** `WidgetDesignParser` accepts `schemaVersion` ≤ 1 only. Newer documents
  fall back to the default look rather than being misread.

Adding an Android widget for another type: add a `WidgetKind` entry (Kotlin) plus a
`NativeWidgetKind` case (Dart, same `id`), a `BaseGlassWidget` subclass, a provider
XML, and a manifest receiver; then add parser tests under `android/app/src/test`.

## iOS WidgetKit widgets (Phase 8)

| Widget | Swift | Families | Refresh |
|---|---|---|---|
| Glass Clock | `Widgets/ClockWidget.swift` | small, medium, large, Lock Screen inline/rectangular/circular | 60 precomputed minute entries, one reload per hour |
| Glass Date and Time | `Widgets/DateClockWidget.swift` | small, medium, Lock Screen rectangular | same minute timeline |
| Glass Battery | `Widgets/BatteryWidget.swift` | small, medium, Lock Screen circular | every 30 min (`.after`) and on every app sync |

Extension target `GlassformWidgets` (`ios/GlassformWidgets/`, iOS 17+), embedded in Runner.

```
Flutter save/delete ─▶ nativeWidgetSyncProvider ─▶ channel "com.qurat.glassform/widgets"
   ─▶ WidgetBridge.swift writes App Group UserDefaults ("designs") ─▶ reloadAllTimelines
Widget ─▶ AppIntentConfiguration (design picked in Edit Widget) ─▶ WidgetSharedData.resolve
```

- **Choosing a design:** iOS has no API for apps to place widgets. The user adds
  "Glass Clock" and so on from the widget gallery, then uses **Edit Widget → Design**.
  Each kind's intent has a `designId: String?` parameter whose options
  (`DynamicOptionsProvider`) list compatible saved designs titled
  "Name · edit time". With nothing chosen, or after the design is deleted, the
  widget shows the kind's default look.
- **Why a String parameter and not an AppEntity:** an `AppEntity` design picker
  persisted in the UI, but the stored value never reached the timeline ("not a
  registered AppEntity identifier"). String options resolve reliably.
- **Keep App Intents types in the extension only.** If they are also compiled into
  Runner, the app bundle gets its own `Metadata.appintents`, which the system prefers.
  Any mismatch with the extension's schema silently turns configured values into
  `nil`. After changing intents, do a clean build (`rm -rf build/ios`).
- **Glass:** iOS widgets can't see the wallpaper, so `GlassBackground` draws the
  same gradient and border over a base matching the app backdrop. The system owns
  the corner shape (`ContainerRelativeShape`), so `cornerRadius` is ignored, and
  iOS 26's tinted and clear Home Screen styles replace the background with system glass.
- **Seconds:** WidgetKit can't tick every second, so `showSeconds` is ignored on iOS.
  The editor says so on iPhone.
- **Battery:** read live from `UIDevice` when the extension can. Otherwise it uses the
  snapshot the app saves on every foreground and sync, labelled "As of HH:mm". With no
  reading at all, it shows "Open Glassform to update". The simulator reports no
  battery level.
- **Schema:** `WidgetDesignParser` (Swift) accepts `schemaVersion` ≤ 1, like Kotlin.

## Weather widgets (Phase 9)

Android `widgets/weather/WeatherWidget` and iOS `Widgets/WeatherWidget.swift` render
designs of type `weather` (Current, Weather + Temperature, Forecast, Minimal). The
Sunrise & Sunset widget isn't native yet.

- **Place:** chosen in the editor (Data → Place) from the offline city list
  (`lib/data/places.dart`) and stored in `WeatherOptions` (`placeName`, `placeCountry`,
  `latitude`, `longitude`; additive fields, so the schema stays at v1). No place means
  the widget shows "Choose a place in Glassform" and makes no request.
- **Fetching:** `WeatherService` (Kotlin and Swift) handles caching, `Expires`,
  `If-Modified-Since` and a 1-hour minimum. Android renders the cache immediately and
  refreshes on a background thread (`goAsync`, 8 s timeout) on the hourly
  `updatePeriodMillis` and after design syncs. iOS fetches in the timeline provider and
  asks again after an hour.
- **States:** live data → "Updated HH:mm" once older than 3 hours → "Weather
  unavailable right now" after a failed fetch with nothing cached.
- **Parsing:** `MetNorwayParser` maps MET `symbol_code`s to six conditions, takes
  high/low over the next 24 hours, and builds the daily forecast from the symbol
  nearest local noon. Kotlin unit tests cover parsing and mapping.
- **In-app previews** keep using sample weather (with the chosen city's name), so the
  app itself stays offline.

## Calendar and photo widgets (Phase 9)

**Calendar** (`widgets/calendar/CalendarWidget`, `Widgets/CalendarWidget.swift`): Today,
Month, Agenda, plus Detailed (date and events) at medium size.
- Today and Month need **no permission**. Agenda reads events only after the user taps
  *Allow calendar access* in the editor (Data section). An explanation dialog comes
  first, then the system prompt. Android uses `READ_CALENDAR` and iOS uses EventKit full
  access; the widget extension uses the app's grant.
- Events come from all visible calendars over the next 7 days. Recurring events are
  expanded (Android `Instances` table, iOS EventKit). They're read on the device while
  drawing and never stored or sent anywhere.
- Refresh: every 30 minutes (Android `updatePeriodMillis`; iOS `.after`, or at midnight
  if sooner). On Android the date can lag up to 30 minutes after midnight.
- No access shows "Allow calendar access in Glassform"; no events shows "No upcoming
  events".

**Photo** (`widgets/photo/PhotoWidget`, `Widgets/PhotoWidget.swift`): single photo or a
2x2 collage.
- Photos are chosen with the **system picker** (`image_picker`, which uses Android Photo
  Picker and iOS PHPicker). The app receives only the selected photos and needs **no
  photo-library permission**. `requestFullMetadata: false`.
- Each photo is re-encoded natively by `importPhoto` (Kotlin `PhotoStore.import`, Swift
  `WidgetBridge.importPhoto`): at most 1080 px, orientation applied, a new JPEG with
  **no EXIF, GPS or camera metadata**. Verified in the simulator: the source's camera
  model and capture date are gone from the stored copy.
- Copies live in Android `filesDir/widget_photos` or the iOS App Group
  `widget_photos/`. Designs store file names only. Every design sync deletes copies no
  saved design references, keeping files younger than an hour so unsaved editor drafts
  survive.
- Widgets decode with downsampling (Android `inSampleSize`, iOS ImageIO thumbnails) to
  stay inside widget memory limits. Photo widgets never refresh on their own.

## Managing placed widgets (Phase 10)

The Installed screen's **On your Home Screen** section lists every placed Glassform
widget (`placedWidgetsProvider`, refreshed whenever the app resumes).
- **Android:** shows the design each widget uses and offers **Change**, which calls
  `assignDesign(appWidgetId, designId)`. The Kotlin bridge only accepts ids that belong
  to Glassform providers, stores the link and re-renders that widget.
- **iOS:** WidgetKit reports which kinds are placed, but an app can't read or change a
  widget's configuration, so the section lists kinds and points to Edit Widget.
  `canAssignDesigns` is false there.
- Saved-design tiles show "On your Home Screen" counts (Android), and deleting a placed
  design warns that the widget will fall back to the default look.

Catalog cards have a favorite heart, the same toggle as on the details screen.

## Frosted glass on the Home Screen

Launchers can't blur the wallpaper behind a widget, and the app's translucent preview
tint looks washed out on a real wallpaper (seen on a Samsung S10). Android's
`GlassRenderer` therefore draws a frosted stand-in (`Frost`), in layers:

1. A readability scrim. It's dark under light text and light under dark text, tinted
   with the wallpaper's main color (`WallpaperManager.getWallpaperColors`, API 27+, no
   permission, the image itself is never read), as a real blur would show.
2. The design's tint and gradient, at the app preview's strength.
3. A soft white sheen from the top-left.
4. The border, plus a brighter highlight along the top edge.

`FrostTest` keeps the scrim choice and strengths readable on any wallpaper. iOS
widgets can't be transparent at all, so `GlassBackground` already paints an opaque base
under the tint and needs none of this.

## Sizes

| `WidgetSize` | Preview canvas (pt) | iOS family | Android cells |
|---|---|---|---|
| small | 170 × 170 | systemSmall | 2 × 2 |
| medium | 364 × 170 | systemMedium | 4 × 2 |
| large | 364 × 382 | systemLarge | 4 × 4 |

Android widgets must be responsive to the size the launcher actually grants. iOS Lock
Screen families come in Phase 8.

## Platform limits (designed around, never faked)

- Apps can't place widgets by themselves. Android can show a pin request on
  launchers that support it; iOS can only show instructions.
- Android launchers can't blur wallpaper, so glass there is translucency + gradient + border.
- Neither OS allows per-second refreshes; clocks use native self-updating text views.
- **Music on iOS**: there's no API for widgets to read other apps' now-playing
  metadata, so the iOS widget is a design only, and the details screen says so.
  Android needs notification-listener access, which the user can decline.
- CPU usage: unavailable on iOS and restricted on Android; the System Monitor widget
  shows it only where permitted.
- Location, calendar, photos and health access are requested only when the user turns
  on a widget that needs them. Weather supports a manually chosen place with no permission.
