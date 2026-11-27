# Release

## Blockers only you can clear

| | Item | Why |
|---|---|---|
| ☐ | **MET Norway contact** in `WeatherService.USER_AGENT` (Kotlin) and `WeatherService.userAgent` (Swift) | MET's terms require a real contact. It rejects the placeholder, so weather widgets show "unavailable" (confirmed on a device). |
| ☐ | **Android upload key**: create one, then copy `android/key.properties.example` to `android/key.properties` | Without it, release builds are signed with the debug key and Google Play won't accept them. Back the key up; it can't be replaced. |
| ☐ | **iOS signing**: Team, bundle ids, App Group `group.com.qurat.glassform` for the app and the extension | See DEVELOPMENT.md → iOS signing and the App Group. |
| ☐ | **Premium product** `glassform_premium` (non-consumable) in App Store Connect and Play Console | The store returns no product until it exists (Play answered code 12 on a device). |
| ☐ | **Privacy policy**: fill in the date, name and contact in `PRIVACY_POLICY.md` and publish it at a URL | Both stores require a policy URL. |
| ☐ | **Translations reviewed** by native speakers (es, de, fr, ar; especially Arabic plurals) | They were written for this release without review. |
| ☐ | **Test on a physical iPhone** | Only the simulator has been tested on iOS. Android was tested on a Samsung S10 (see DEVELOPMENT.md → Device test log). |
| ☐ | **Store screenshots** and listing text | |

## Done in Phase 17

- Original app icon, generated in code (`tool/icon/make_icon.py`): every iOS size
  (opaque, as the App Store requires), Android legacy and round icons, and an
  adaptive icon with the artwork inside the safe zone. Store artwork is
  `tool/icon/icon_1024.png`.
- Android release signing reads `android/key.properties` and falls back to the debug key
  with a build warning.
- iOS privacy manifests (`PrivacyInfo.xcprivacy`) for the app and the widget extension:
  no tracking, no collected data, and reasons for `UserDefaults` (App Group, `1C8F.1`)
  and file timestamps (photo pruning, `C617.1`).
- Privacy policy draft and store privacy answers (below).

## Build

Version: `pubspec.yaml` → `version: 1.0.0+1` (name+code). Raise the code on every upload.

```bash
flutter test && flutter analyze
(cd android && ./gradlew :app:testDebugUnitTest)

# Android App Bundle for Google Play
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols/android

# iOS archive (then upload with Xcode Organizer or Transporter)
flutter build ipa --release --obfuscate --split-debug-info=build/symbols/ios
```

Keep `build/symbols/` privately, per release: it's needed to read stack traces from
obfuscated builds. Don't commit it or upload it anywhere.

## Store privacy answers

Glassform's code sends nothing to the developer, so the honest answer on both stores is
"no data collected". Notes for the edge cases:

### Apple: App Privacy

- **Data Not Collected.**
- Purchases: Apple processes them; the developer receives nothing.
- Weather: a user-chosen city's coordinates go to MET Norway only to answer that
  request (real-time servicing). It isn't the device's location, and it isn't
  retained or linked to the user.
- Diagnostics: local only. The user can copy the report themselves; the app never
  sends it.
- Tracking: none (`NSPrivacyTracking` = false, no ATT prompt needed).

### Google Play: Data safety

- **Does your app collect or share any of the required user data types?** No.
- Is all user data encrypted in transit? Yes (the weather request uses HTTPS).
- Users can request data deletion? Not applicable (nothing is collected). Users can
  erase all local data under Settings → Reset app data.
- Weather: not declared as Location, because it's a place the user picks from a list,
  not the device's location. If you'd rather be conservative, declare "Approximate
  location: shared, not collected, optional, for app functionality".

Recheck these answers against the release build before each submission
(DEVELOPMENT.md → Privacy checklist).
