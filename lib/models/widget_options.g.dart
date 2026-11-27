// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'widget_options.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ClockOptions _$ClockOptionsFromJson(Map<String, dynamic> json) => ClockOptions(
  timeFormat:
      $enumDecodeNullable(_$TimeFormatEnumMap, json['timeFormat']) ??
      TimeFormat.system,
  showSeconds: json['showSeconds'] as bool? ?? false,
  showDate: json['showDate'] as bool? ?? true,
  timeZones:
      (json['timeZones'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>['Europe/London', 'Asia/Tokyo'],
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$ClockOptionsToJson(ClockOptions instance) =>
    <String, dynamic>{
      'timeFormat': _$TimeFormatEnumMap[instance.timeFormat]!,
      'showSeconds': instance.showSeconds,
      'showDate': instance.showDate,
      'timeZones': instance.timeZones,
      'kind': instance.$type,
    };

const _$TimeFormatEnumMap = {
  TimeFormat.system: 'system',
  TimeFormat.h12: 'h12',
  TimeFormat.h24: 'h24',
};

WeatherOptions _$WeatherOptionsFromJson(Map<String, dynamic> json) =>
    WeatherOptions(
      unit:
          $enumDecodeNullable(_$TemperatureUnitEnumMap, json['unit']) ??
          TemperatureUnit.system,
      showCondition: json['showCondition'] as bool? ?? true,
      showForecast: json['showForecast'] as bool? ?? false,
      showHighLow: json['showHighLow'] as bool? ?? true,
      useDeviceLocation: json['useDeviceLocation'] as bool? ?? false,
      placeName: json['placeName'] as String? ?? '',
      placeCountry: json['placeCountry'] as String? ?? '',
      latitude: (json['latitude'] as num?)?.toDouble(),
      longitude: (json['longitude'] as num?)?.toDouble(),
      $type: json['kind'] as String?,
    );

Map<String, dynamic> _$WeatherOptionsToJson(WeatherOptions instance) =>
    <String, dynamic>{
      'unit': _$TemperatureUnitEnumMap[instance.unit]!,
      'showCondition': instance.showCondition,
      'showForecast': instance.showForecast,
      'showHighLow': instance.showHighLow,
      'useDeviceLocation': instance.useDeviceLocation,
      'placeName': instance.placeName,
      'placeCountry': instance.placeCountry,
      'latitude': ?instance.latitude,
      'longitude': ?instance.longitude,
      'kind': instance.$type,
    };

const _$TemperatureUnitEnumMap = {
  TemperatureUnit.system: 'system',
  TemperatureUnit.celsius: 'celsius',
  TemperatureUnit.fahrenheit: 'fahrenheit',
};

CalendarOptions _$CalendarOptionsFromJson(Map<String, dynamic> json) =>
    CalendarOptions(
      view:
          $enumDecodeNullable(_$CalendarViewEnumMap, json['view']) ??
          CalendarView.today,
      maxEvents: (json['maxEvents'] as num?)?.toInt() ?? 3,
      weekStartsMonday: json['weekStartsMonday'] as bool? ?? true,
      $type: json['kind'] as String?,
    );

Map<String, dynamic> _$CalendarOptionsToJson(CalendarOptions instance) =>
    <String, dynamic>{
      'view': _$CalendarViewEnumMap[instance.view]!,
      'maxEvents': instance.maxEvents,
      'weekStartsMonday': instance.weekStartsMonday,
      'kind': instance.$type,
    };

const _$CalendarViewEnumMap = {
  CalendarView.today: 'today',
  CalendarView.month: 'month',
  CalendarView.agenda: 'agenda',
};

BatteryOptions _$BatteryOptionsFromJson(Map<String, dynamic> json) =>
    BatteryOptions(
      display:
          $enumDecodeNullable(_$BatteryDisplayEnumMap, json['display']) ??
          BatteryDisplay.text,
      showChargingStatus: json['showChargingStatus'] as bool? ?? true,
      $type: json['kind'] as String?,
    );

Map<String, dynamic> _$BatteryOptionsToJson(BatteryOptions instance) =>
    <String, dynamic>{
      'display': _$BatteryDisplayEnumMap[instance.display]!,
      'showChargingStatus': instance.showChargingStatus,
      'kind': instance.$type,
    };

const _$BatteryDisplayEnumMap = {
  BatteryDisplay.text: 'text',
  BatteryDisplay.ring: 'ring',
};

PhotoOptions _$PhotoOptionsFromJson(Map<String, dynamic> json) => PhotoOptions(
  photoCount: (json['photoCount'] as num?)?.toInt() ?? 1,
  photos:
      (json['photos'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$PhotoOptionsToJson(PhotoOptions instance) =>
    <String, dynamic>{
      'photoCount': instance.photoCount,
      'photos': instance.photos,
      'kind': instance.$type,
    };

QuoteOptions _$QuoteOptionsFromJson(Map<String, dynamic> json) => QuoteOptions(
  showAuthor: json['showAuthor'] as bool? ?? true,
  rotateDaily: json['rotateDaily'] as bool? ?? true,
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$QuoteOptionsToJson(QuoteOptions instance) =>
    <String, dynamic>{
      'showAuthor': instance.showAuthor,
      'rotateDaily': instance.rotateDaily,
      'kind': instance.$type,
    };

MusicOptions _$MusicOptionsFromJson(Map<String, dynamic> json) => MusicOptions(
  showArtwork: json['showArtwork'] as bool? ?? true,
  showControls: json['showControls'] as bool? ?? true,
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$MusicOptionsToJson(MusicOptions instance) =>
    <String, dynamic>{
      'showArtwork': instance.showArtwork,
      'showControls': instance.showControls,
      'kind': instance.$type,
    };

FitnessOptions _$FitnessOptionsFromJson(Map<String, dynamic> json) =>
    FitnessOptions(
      dailyGoal: (json['dailyGoal'] as num?)?.toInt() ?? 8000,
      showProgress: json['showProgress'] as bool? ?? true,
      $type: json['kind'] as String?,
    );

Map<String, dynamic> _$FitnessOptionsToJson(FitnessOptions instance) =>
    <String, dynamic>{
      'dailyGoal': instance.dailyGoal,
      'showProgress': instance.showProgress,
      'kind': instance.$type,
    };

SystemOptions _$SystemOptionsFromJson(Map<String, dynamic> json) =>
    SystemOptions(
      showLabels: json['showLabels'] as bool? ?? true,
      $type: json['kind'] as String?,
    );

Map<String, dynamic> _$SystemOptionsToJson(SystemOptions instance) =>
    <String, dynamic>{
      'showLabels': instance.showLabels,
      'kind': instance.$type,
    };

CountdownOptions _$CountdownOptionsFromJson(Map<String, dynamic> json) =>
    CountdownOptions(
      title: json['title'] as String? ?? '',
      targetDate: json['targetDate'] as String? ?? '',
      $type: json['kind'] as String?,
    );

Map<String, dynamic> _$CountdownOptionsToJson(CountdownOptions instance) =>
    <String, dynamic>{
      'title': instance.title,
      'targetDate': instance.targetDate,
      'kind': instance.$type,
    };

CompassOptions _$CompassOptionsFromJson(Map<String, dynamic> json) =>
    CompassOptions(
      showDegrees: json['showDegrees'] as bool? ?? true,
      $type: json['kind'] as String?,
    );

Map<String, dynamic> _$CompassOptionsToJson(CompassOptions instance) =>
    <String, dynamic>{
      'showDegrees': instance.showDegrees,
      'kind': instance.$type,
    };

NotesOptions _$NotesOptionsFromJson(Map<String, dynamic> json) => NotesOptions(
  text: json['text'] as String? ?? '',
  $type: json['kind'] as String?,
);

Map<String, dynamic> _$NotesOptionsToJson(NotesOptions instance) =>
    <String, dynamic>{'text': instance.text, 'kind': instance.$type};

ShortcutOptions _$ShortcutOptionsFromJson(Map<String, dynamic> json) =>
    ShortcutOptions(
      label: json['label'] as String? ?? '',
      $type: json['kind'] as String?,
    );

Map<String, dynamic> _$ShortcutOptionsToJson(ShortcutOptions instance) =>
    <String, dynamic>{'label': instance.label, 'kind': instance.$type};
