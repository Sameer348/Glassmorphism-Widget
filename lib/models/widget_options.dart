import 'package:freezed_annotation/freezed_annotation.dart';

import 'widget_type.dart';

part 'widget_options.freezed.dart';
part 'widget_options.g.dart';

enum TimeFormat { system, h12, h24 }

enum TemperatureUnit { system, celsius, fahrenheit }

enum CalendarView { today, month, agenda }

enum BatteryDisplay { text, ring }

/// Typed, per-family options. Serialized with a `kind` discriminator.
@Freezed(unionKey: 'kind')
sealed class WidgetOptions with _$WidgetOptions {
  @FreezedUnionValue('clock')
  const factory WidgetOptions.clock({
    @Default(TimeFormat.system) TimeFormat timeFormat,
    @Default(false) bool showSeconds,
    @Default(true) bool showDate,

    /// IANA time zone ids, used by world clocks.
    @Default(<String>['Europe/London', 'Asia/Tokyo']) List<String> timeZones,
  }) = ClockOptions;

  @FreezedUnionValue('weather')
  const factory WidgetOptions.weather({
    @Default(TemperatureUnit.system) TemperatureUnit unit,
    @Default(true) bool showCondition,
    @Default(false) bool showForecast,
    @Default(true) bool showHighLow,

    /// Reserved for optional device-location weather (not offered yet).
    /// Glassform currently uses only the manually chosen place below, so no
    /// location permission is ever requested.
    @Default(false) bool useDeviceLocation,

    /// Chosen place. Empty name means "not chosen yet": live widgets then
    /// ask the user to pick one, and no request is made.
    @Default('') String placeName,
    @Default('') String placeCountry,
    double? latitude,
    double? longitude,
  }) = WeatherOptions;

  @FreezedUnionValue('calendar')
  const factory WidgetOptions.calendar({
    @Default(CalendarView.today) CalendarView view,
    @Default(3) int maxEvents,
    @Default(true) bool weekStartsMonday,
  }) = CalendarOptions;

  @FreezedUnionValue('battery')
  const factory WidgetOptions.battery({
    @Default(BatteryDisplay.text) BatteryDisplay display,
    @Default(true) bool showChargingStatus,
  }) = BatteryOptions;

  @FreezedUnionValue('photo')
  const factory WidgetOptions.photo({
    @Default(1) int photoCount,

    /// File names of the user's chosen photos inside the widget photo
    /// directory (never paths or library identifiers). Empty means "not
    /// chosen yet": widgets show placeholders.
    @Default(<String>[]) List<String> photos,
  }) = PhotoOptions;

  @FreezedUnionValue('quote')
  const factory WidgetOptions.quote({
    @Default(true) bool showAuthor,
    @Default(true) bool rotateDaily,
  }) = QuoteOptions;

  @FreezedUnionValue('music')
  const factory WidgetOptions.music({
    @Default(true) bool showArtwork,
    @Default(true) bool showControls,
  }) = MusicOptions;

  @FreezedUnionValue('fitness')
  const factory WidgetOptions.fitness({
    @Default(8000) int dailyGoal,
    @Default(true) bool showProgress,
  }) = FitnessOptions;

  @FreezedUnionValue('system')
  const factory WidgetOptions.system({@Default(true) bool showLabels}) =
      SystemOptions;

  @FreezedUnionValue('countdown')
  const factory WidgetOptions.countdown({
    @Default('') String title,

    /// Target day as `yyyy-MM-dd`. Empty means "next New Year's Day".
    @Default('') String targetDate,
  }) = CountdownOptions;

  @FreezedUnionValue('compass')
  const factory WidgetOptions.compass({@Default(true) bool showDegrees}) =
      CompassOptions;

  @FreezedUnionValue('notes')
  const factory WidgetOptions.notes({@Default('') String text}) = NotesOptions;

  @FreezedUnionValue('shortcut')
  const factory WidgetOptions.shortcut({@Default('') String label}) =
      ShortcutOptions;

  factory WidgetOptions.fromJson(Map<String, Object?> json) =>
      _$WidgetOptionsFromJson(json);

  /// Default options for a widget type. Exhaustive: adding a [WidgetType]
  /// fails compilation until its options family is chosen here.
  static WidgetOptions defaultsFor(WidgetType type) => switch (type) {
    WidgetType.clock ||
    WidgetType.digitalClock ||
    WidgetType.analogClock ||
    WidgetType.worldClock ||
    WidgetType.date => const WidgetOptions.clock(),
    WidgetType.weather ||
    WidgetType.sunriseSunset => const WidgetOptions.weather(),
    WidgetType.calendar => const WidgetOptions.calendar(),
    WidgetType.battery => const WidgetOptions.battery(),
    WidgetType.photo => const WidgetOptions.photo(),
    WidgetType.quote => const WidgetOptions.quote(),
    WidgetType.music => const WidgetOptions.music(),
    WidgetType.steps => const WidgetOptions.fitness(),
    WidgetType.system ||
    WidgetType.storage ||
    WidgetType.network ||
    WidgetType.deviceInfo => const WidgetOptions.system(),
    WidgetType.countdown => const WidgetOptions.countdown(),
    WidgetType.compass => const WidgetOptions.compass(),
    WidgetType.notes => const WidgetOptions.notes(),
    WidgetType.shortcut => const WidgetOptions.shortcut(),
  };
}
