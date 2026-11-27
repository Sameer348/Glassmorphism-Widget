// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'widget_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
WidgetOptions _$WidgetOptionsFromJson(
  Map<String, dynamic> json
) {
        switch (json['kind']) {
                  case 'clock':
          return ClockOptions.fromJson(
            json
          );
                case 'weather':
          return WeatherOptions.fromJson(
            json
          );
                case 'calendar':
          return CalendarOptions.fromJson(
            json
          );
                case 'battery':
          return BatteryOptions.fromJson(
            json
          );
                case 'photo':
          return PhotoOptions.fromJson(
            json
          );
                case 'quote':
          return QuoteOptions.fromJson(
            json
          );
                case 'music':
          return MusicOptions.fromJson(
            json
          );
                case 'fitness':
          return FitnessOptions.fromJson(
            json
          );
                case 'system':
          return SystemOptions.fromJson(
            json
          );
                case 'countdown':
          return CountdownOptions.fromJson(
            json
          );
                case 'compass':
          return CompassOptions.fromJson(
            json
          );
                case 'notes':
          return NotesOptions.fromJson(
            json
          );
                case 'shortcut':
          return ShortcutOptions.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'kind',
  'WidgetOptions',
  'Invalid union type "${json['kind']}"!'
);
        }
      
}

/// @nodoc
mixin _$WidgetOptions {



  /// Serializes this WidgetOptions to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetOptions);
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'WidgetOptions()';
}


}

/// @nodoc
class $WidgetOptionsCopyWith<$Res>  {
$WidgetOptionsCopyWith(WidgetOptions _, $Res Function(WidgetOptions) __);
}


/// Adds pattern-matching-related methods to [WidgetOptions].
extension WidgetOptionsPatterns on WidgetOptions {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ClockOptions value)?  clock,TResult Function( WeatherOptions value)?  weather,TResult Function( CalendarOptions value)?  calendar,TResult Function( BatteryOptions value)?  battery,TResult Function( PhotoOptions value)?  photo,TResult Function( QuoteOptions value)?  quote,TResult Function( MusicOptions value)?  music,TResult Function( FitnessOptions value)?  fitness,TResult Function( SystemOptions value)?  system,TResult Function( CountdownOptions value)?  countdown,TResult Function( CompassOptions value)?  compass,TResult Function( NotesOptions value)?  notes,TResult Function( ShortcutOptions value)?  shortcut,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ClockOptions() when clock != null:
return clock(_that);case WeatherOptions() when weather != null:
return weather(_that);case CalendarOptions() when calendar != null:
return calendar(_that);case BatteryOptions() when battery != null:
return battery(_that);case PhotoOptions() when photo != null:
return photo(_that);case QuoteOptions() when quote != null:
return quote(_that);case MusicOptions() when music != null:
return music(_that);case FitnessOptions() when fitness != null:
return fitness(_that);case SystemOptions() when system != null:
return system(_that);case CountdownOptions() when countdown != null:
return countdown(_that);case CompassOptions() when compass != null:
return compass(_that);case NotesOptions() when notes != null:
return notes(_that);case ShortcutOptions() when shortcut != null:
return shortcut(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ClockOptions value)  clock,required TResult Function( WeatherOptions value)  weather,required TResult Function( CalendarOptions value)  calendar,required TResult Function( BatteryOptions value)  battery,required TResult Function( PhotoOptions value)  photo,required TResult Function( QuoteOptions value)  quote,required TResult Function( MusicOptions value)  music,required TResult Function( FitnessOptions value)  fitness,required TResult Function( SystemOptions value)  system,required TResult Function( CountdownOptions value)  countdown,required TResult Function( CompassOptions value)  compass,required TResult Function( NotesOptions value)  notes,required TResult Function( ShortcutOptions value)  shortcut,}){
final _that = this;
switch (_that) {
case ClockOptions():
return clock(_that);case WeatherOptions():
return weather(_that);case CalendarOptions():
return calendar(_that);case BatteryOptions():
return battery(_that);case PhotoOptions():
return photo(_that);case QuoteOptions():
return quote(_that);case MusicOptions():
return music(_that);case FitnessOptions():
return fitness(_that);case SystemOptions():
return system(_that);case CountdownOptions():
return countdown(_that);case CompassOptions():
return compass(_that);case NotesOptions():
return notes(_that);case ShortcutOptions():
return shortcut(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ClockOptions value)?  clock,TResult? Function( WeatherOptions value)?  weather,TResult? Function( CalendarOptions value)?  calendar,TResult? Function( BatteryOptions value)?  battery,TResult? Function( PhotoOptions value)?  photo,TResult? Function( QuoteOptions value)?  quote,TResult? Function( MusicOptions value)?  music,TResult? Function( FitnessOptions value)?  fitness,TResult? Function( SystemOptions value)?  system,TResult? Function( CountdownOptions value)?  countdown,TResult? Function( CompassOptions value)?  compass,TResult? Function( NotesOptions value)?  notes,TResult? Function( ShortcutOptions value)?  shortcut,}){
final _that = this;
switch (_that) {
case ClockOptions() when clock != null:
return clock(_that);case WeatherOptions() when weather != null:
return weather(_that);case CalendarOptions() when calendar != null:
return calendar(_that);case BatteryOptions() when battery != null:
return battery(_that);case PhotoOptions() when photo != null:
return photo(_that);case QuoteOptions() when quote != null:
return quote(_that);case MusicOptions() when music != null:
return music(_that);case FitnessOptions() when fitness != null:
return fitness(_that);case SystemOptions() when system != null:
return system(_that);case CountdownOptions() when countdown != null:
return countdown(_that);case CompassOptions() when compass != null:
return compass(_that);case NotesOptions() when notes != null:
return notes(_that);case ShortcutOptions() when shortcut != null:
return shortcut(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( TimeFormat timeFormat,  bool showSeconds,  bool showDate,  List<String> timeZones)?  clock,TResult Function( TemperatureUnit unit,  bool showCondition,  bool showForecast,  bool showHighLow,  bool useDeviceLocation,  String placeName,  String placeCountry,  double? latitude,  double? longitude)?  weather,TResult Function( CalendarView view,  int maxEvents,  bool weekStartsMonday)?  calendar,TResult Function( BatteryDisplay display,  bool showChargingStatus)?  battery,TResult Function( int photoCount,  List<String> photos)?  photo,TResult Function( bool showAuthor,  bool rotateDaily)?  quote,TResult Function( bool showArtwork,  bool showControls)?  music,TResult Function( int dailyGoal,  bool showProgress)?  fitness,TResult Function( bool showLabels)?  system,TResult Function( String title,  String targetDate)?  countdown,TResult Function( bool showDegrees)?  compass,TResult Function( String text)?  notes,TResult Function( String label)?  shortcut,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ClockOptions() when clock != null:
return clock(_that.timeFormat,_that.showSeconds,_that.showDate,_that.timeZones);case WeatherOptions() when weather != null:
return weather(_that.unit,_that.showCondition,_that.showForecast,_that.showHighLow,_that.useDeviceLocation,_that.placeName,_that.placeCountry,_that.latitude,_that.longitude);case CalendarOptions() when calendar != null:
return calendar(_that.view,_that.maxEvents,_that.weekStartsMonday);case BatteryOptions() when battery != null:
return battery(_that.display,_that.showChargingStatus);case PhotoOptions() when photo != null:
return photo(_that.photoCount,_that.photos);case QuoteOptions() when quote != null:
return quote(_that.showAuthor,_that.rotateDaily);case MusicOptions() when music != null:
return music(_that.showArtwork,_that.showControls);case FitnessOptions() when fitness != null:
return fitness(_that.dailyGoal,_that.showProgress);case SystemOptions() when system != null:
return system(_that.showLabels);case CountdownOptions() when countdown != null:
return countdown(_that.title,_that.targetDate);case CompassOptions() when compass != null:
return compass(_that.showDegrees);case NotesOptions() when notes != null:
return notes(_that.text);case ShortcutOptions() when shortcut != null:
return shortcut(_that.label);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( TimeFormat timeFormat,  bool showSeconds,  bool showDate,  List<String> timeZones)  clock,required TResult Function( TemperatureUnit unit,  bool showCondition,  bool showForecast,  bool showHighLow,  bool useDeviceLocation,  String placeName,  String placeCountry,  double? latitude,  double? longitude)  weather,required TResult Function( CalendarView view,  int maxEvents,  bool weekStartsMonday)  calendar,required TResult Function( BatteryDisplay display,  bool showChargingStatus)  battery,required TResult Function( int photoCount,  List<String> photos)  photo,required TResult Function( bool showAuthor,  bool rotateDaily)  quote,required TResult Function( bool showArtwork,  bool showControls)  music,required TResult Function( int dailyGoal,  bool showProgress)  fitness,required TResult Function( bool showLabels)  system,required TResult Function( String title,  String targetDate)  countdown,required TResult Function( bool showDegrees)  compass,required TResult Function( String text)  notes,required TResult Function( String label)  shortcut,}) {final _that = this;
switch (_that) {
case ClockOptions():
return clock(_that.timeFormat,_that.showSeconds,_that.showDate,_that.timeZones);case WeatherOptions():
return weather(_that.unit,_that.showCondition,_that.showForecast,_that.showHighLow,_that.useDeviceLocation,_that.placeName,_that.placeCountry,_that.latitude,_that.longitude);case CalendarOptions():
return calendar(_that.view,_that.maxEvents,_that.weekStartsMonday);case BatteryOptions():
return battery(_that.display,_that.showChargingStatus);case PhotoOptions():
return photo(_that.photoCount,_that.photos);case QuoteOptions():
return quote(_that.showAuthor,_that.rotateDaily);case MusicOptions():
return music(_that.showArtwork,_that.showControls);case FitnessOptions():
return fitness(_that.dailyGoal,_that.showProgress);case SystemOptions():
return system(_that.showLabels);case CountdownOptions():
return countdown(_that.title,_that.targetDate);case CompassOptions():
return compass(_that.showDegrees);case NotesOptions():
return notes(_that.text);case ShortcutOptions():
return shortcut(_that.label);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( TimeFormat timeFormat,  bool showSeconds,  bool showDate,  List<String> timeZones)?  clock,TResult? Function( TemperatureUnit unit,  bool showCondition,  bool showForecast,  bool showHighLow,  bool useDeviceLocation,  String placeName,  String placeCountry,  double? latitude,  double? longitude)?  weather,TResult? Function( CalendarView view,  int maxEvents,  bool weekStartsMonday)?  calendar,TResult? Function( BatteryDisplay display,  bool showChargingStatus)?  battery,TResult? Function( int photoCount,  List<String> photos)?  photo,TResult? Function( bool showAuthor,  bool rotateDaily)?  quote,TResult? Function( bool showArtwork,  bool showControls)?  music,TResult? Function( int dailyGoal,  bool showProgress)?  fitness,TResult? Function( bool showLabels)?  system,TResult? Function( String title,  String targetDate)?  countdown,TResult? Function( bool showDegrees)?  compass,TResult? Function( String text)?  notes,TResult? Function( String label)?  shortcut,}) {final _that = this;
switch (_that) {
case ClockOptions() when clock != null:
return clock(_that.timeFormat,_that.showSeconds,_that.showDate,_that.timeZones);case WeatherOptions() when weather != null:
return weather(_that.unit,_that.showCondition,_that.showForecast,_that.showHighLow,_that.useDeviceLocation,_that.placeName,_that.placeCountry,_that.latitude,_that.longitude);case CalendarOptions() when calendar != null:
return calendar(_that.view,_that.maxEvents,_that.weekStartsMonday);case BatteryOptions() when battery != null:
return battery(_that.display,_that.showChargingStatus);case PhotoOptions() when photo != null:
return photo(_that.photoCount,_that.photos);case QuoteOptions() when quote != null:
return quote(_that.showAuthor,_that.rotateDaily);case MusicOptions() when music != null:
return music(_that.showArtwork,_that.showControls);case FitnessOptions() when fitness != null:
return fitness(_that.dailyGoal,_that.showProgress);case SystemOptions() when system != null:
return system(_that.showLabels);case CountdownOptions() when countdown != null:
return countdown(_that.title,_that.targetDate);case CompassOptions() when compass != null:
return compass(_that.showDegrees);case NotesOptions() when notes != null:
return notes(_that.text);case ShortcutOptions() when shortcut != null:
return shortcut(_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class ClockOptions implements WidgetOptions {
  const ClockOptions({this.timeFormat = TimeFormat.system, this.showSeconds = false, this.showDate = true,  List<String> timeZones = const <String>['Europe/London', 'Asia/Tokyo'],  String? $type}): _timeZones = timeZones,$type = $type ?? 'clock';
  factory ClockOptions.fromJson(Map<String, dynamic> json) => _$ClockOptionsFromJson(json);

@JsonKey() final  TimeFormat timeFormat;
@JsonKey() final  bool showSeconds;
@JsonKey() final  bool showDate;
/// IANA time zone ids, used by world clocks.
 final  List<String> _timeZones;
/// IANA time zone ids, used by world clocks.
@JsonKey() List<String> get timeZones {
  if (_timeZones is EqualUnmodifiableListView) return _timeZones;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_timeZones);
}


@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ClockOptionsCopyWith<ClockOptions> get copyWith => _$ClockOptionsCopyWithImpl<ClockOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ClockOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ClockOptions&&(identical(other.timeFormat, timeFormat) || other.timeFormat == timeFormat)&&(identical(other.showSeconds, showSeconds) || other.showSeconds == showSeconds)&&(identical(other.showDate, showDate) || other.showDate == showDate)&&const DeepCollectionEquality().equals(other.timeZones, _timeZones));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,timeFormat,showSeconds,showDate,const DeepCollectionEquality().hash(_timeZones));
}

@override
String toString() {
    return 'WidgetOptions.clock(timeFormat: $timeFormat, showSeconds: $showSeconds, showDate: $showDate, timeZones: $timeZones)';
}


}

/// @nodoc
abstract mixin class $ClockOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $ClockOptionsCopyWith(ClockOptions value, $Res Function(ClockOptions) _then) = _$ClockOptionsCopyWithImpl;
@useResult
$Res call({
 TimeFormat timeFormat, bool showSeconds, bool showDate, List<String> timeZones
});




}
/// @nodoc
class _$ClockOptionsCopyWithImpl<$Res>
    implements $ClockOptionsCopyWith<$Res> {
  _$ClockOptionsCopyWithImpl(this._self, this._then);

  final ClockOptions _self;
  final $Res Function(ClockOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? timeFormat = null,Object? showSeconds = null,Object? showDate = null,Object? timeZones = null,}) {
  return _then(ClockOptions(
timeFormat: null == timeFormat ? _self.timeFormat : timeFormat // ignore: cast_nullable_to_non_nullable
as TimeFormat,showSeconds: null == showSeconds ? _self.showSeconds : showSeconds // ignore: cast_nullable_to_non_nullable
as bool,showDate: null == showDate ? _self.showDate : showDate // ignore: cast_nullable_to_non_nullable
as bool,timeZones: null == timeZones ? _self._timeZones : timeZones // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class WeatherOptions implements WidgetOptions {
  const WeatherOptions({this.unit = TemperatureUnit.system, this.showCondition = true, this.showForecast = false, this.showHighLow = true, this.useDeviceLocation = false, this.placeName = '', this.placeCountry = '', this.latitude, this.longitude,  String? $type}): $type = $type ?? 'weather';
  factory WeatherOptions.fromJson(Map<String, dynamic> json) => _$WeatherOptionsFromJson(json);

@JsonKey() final  TemperatureUnit unit;
@JsonKey() final  bool showCondition;
@JsonKey() final  bool showForecast;
@JsonKey() final  bool showHighLow;
/// Reserved for optional device-location weather (not offered yet).
/// Glassform currently uses only the manually chosen place below, so no
/// location permission is ever requested.
@JsonKey() final  bool useDeviceLocation;
/// Chosen place. Empty name means "not chosen yet": live widgets then
/// ask the user to pick one, and no request is made.
@JsonKey() final  String placeName;
@JsonKey() final  String placeCountry;
 final  double? latitude;
 final  double? longitude;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WeatherOptionsCopyWith<WeatherOptions> get copyWith => _$WeatherOptionsCopyWithImpl<WeatherOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WeatherOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is WeatherOptions&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.showCondition, showCondition) || other.showCondition == showCondition)&&(identical(other.showForecast, showForecast) || other.showForecast == showForecast)&&(identical(other.showHighLow, showHighLow) || other.showHighLow == showHighLow)&&(identical(other.useDeviceLocation, useDeviceLocation) || other.useDeviceLocation == useDeviceLocation)&&(identical(other.placeName, placeName) || other.placeName == placeName)&&(identical(other.placeCountry, placeCountry) || other.placeCountry == placeCountry)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,unit,showCondition,showForecast,showHighLow,useDeviceLocation,placeName,placeCountry,latitude,longitude);
}

@override
String toString() {
    return 'WidgetOptions.weather(unit: $unit, showCondition: $showCondition, showForecast: $showForecast, showHighLow: $showHighLow, useDeviceLocation: $useDeviceLocation, placeName: $placeName, placeCountry: $placeCountry, latitude: $latitude, longitude: $longitude)';
}


}

/// @nodoc
abstract mixin class $WeatherOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $WeatherOptionsCopyWith(WeatherOptions value, $Res Function(WeatherOptions) _then) = _$WeatherOptionsCopyWithImpl;
@useResult
$Res call({
 TemperatureUnit unit, bool showCondition, bool showForecast, bool showHighLow, bool useDeviceLocation, String placeName, String placeCountry, double? latitude, double? longitude
});




}
/// @nodoc
class _$WeatherOptionsCopyWithImpl<$Res>
    implements $WeatherOptionsCopyWith<$Res> {
  _$WeatherOptionsCopyWithImpl(this._self, this._then);

  final WeatherOptions _self;
  final $Res Function(WeatherOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? unit = null,Object? showCondition = null,Object? showForecast = null,Object? showHighLow = null,Object? useDeviceLocation = null,Object? placeName = null,Object? placeCountry = null,Object? latitude = freezed,Object? longitude = freezed,}) {
  return _then(WeatherOptions(
unit: null == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as TemperatureUnit,showCondition: null == showCondition ? _self.showCondition : showCondition // ignore: cast_nullable_to_non_nullable
as bool,showForecast: null == showForecast ? _self.showForecast : showForecast // ignore: cast_nullable_to_non_nullable
as bool,showHighLow: null == showHighLow ? _self.showHighLow : showHighLow // ignore: cast_nullable_to_non_nullable
as bool,useDeviceLocation: null == useDeviceLocation ? _self.useDeviceLocation : useDeviceLocation // ignore: cast_nullable_to_non_nullable
as bool,placeName: null == placeName ? _self.placeName : placeName // ignore: cast_nullable_to_non_nullable
as String,placeCountry: null == placeCountry ? _self.placeCountry : placeCountry // ignore: cast_nullable_to_non_nullable
as String,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class CalendarOptions implements WidgetOptions {
  const CalendarOptions({this.view = CalendarView.today, this.maxEvents = 3, this.weekStartsMonday = true,  String? $type}): $type = $type ?? 'calendar';
  factory CalendarOptions.fromJson(Map<String, dynamic> json) => _$CalendarOptionsFromJson(json);

@JsonKey() final  CalendarView view;
@JsonKey() final  int maxEvents;
@JsonKey() final  bool weekStartsMonday;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CalendarOptionsCopyWith<CalendarOptions> get copyWith => _$CalendarOptionsCopyWithImpl<CalendarOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CalendarOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CalendarOptions&&(identical(other.view, view) || other.view == view)&&(identical(other.maxEvents, maxEvents) || other.maxEvents == maxEvents)&&(identical(other.weekStartsMonday, weekStartsMonday) || other.weekStartsMonday == weekStartsMonday));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,view,maxEvents,weekStartsMonday);
}

@override
String toString() {
    return 'WidgetOptions.calendar(view: $view, maxEvents: $maxEvents, weekStartsMonday: $weekStartsMonday)';
}


}

/// @nodoc
abstract mixin class $CalendarOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $CalendarOptionsCopyWith(CalendarOptions value, $Res Function(CalendarOptions) _then) = _$CalendarOptionsCopyWithImpl;
@useResult
$Res call({
 CalendarView view, int maxEvents, bool weekStartsMonday
});




}
/// @nodoc
class _$CalendarOptionsCopyWithImpl<$Res>
    implements $CalendarOptionsCopyWith<$Res> {
  _$CalendarOptionsCopyWithImpl(this._self, this._then);

  final CalendarOptions _self;
  final $Res Function(CalendarOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? view = null,Object? maxEvents = null,Object? weekStartsMonday = null,}) {
  return _then(CalendarOptions(
view: null == view ? _self.view : view // ignore: cast_nullable_to_non_nullable
as CalendarView,maxEvents: null == maxEvents ? _self.maxEvents : maxEvents // ignore: cast_nullable_to_non_nullable
as int,weekStartsMonday: null == weekStartsMonday ? _self.weekStartsMonday : weekStartsMonday // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class BatteryOptions implements WidgetOptions {
  const BatteryOptions({this.display = BatteryDisplay.text, this.showChargingStatus = true,  String? $type}): $type = $type ?? 'battery';
  factory BatteryOptions.fromJson(Map<String, dynamic> json) => _$BatteryOptionsFromJson(json);

@JsonKey() final  BatteryDisplay display;
@JsonKey() final  bool showChargingStatus;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BatteryOptionsCopyWith<BatteryOptions> get copyWith => _$BatteryOptionsCopyWithImpl<BatteryOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BatteryOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BatteryOptions&&(identical(other.display, display) || other.display == display)&&(identical(other.showChargingStatus, showChargingStatus) || other.showChargingStatus == showChargingStatus));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,display,showChargingStatus);
}

@override
String toString() {
    return 'WidgetOptions.battery(display: $display, showChargingStatus: $showChargingStatus)';
}


}

/// @nodoc
abstract mixin class $BatteryOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $BatteryOptionsCopyWith(BatteryOptions value, $Res Function(BatteryOptions) _then) = _$BatteryOptionsCopyWithImpl;
@useResult
$Res call({
 BatteryDisplay display, bool showChargingStatus
});




}
/// @nodoc
class _$BatteryOptionsCopyWithImpl<$Res>
    implements $BatteryOptionsCopyWith<$Res> {
  _$BatteryOptionsCopyWithImpl(this._self, this._then);

  final BatteryOptions _self;
  final $Res Function(BatteryOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? display = null,Object? showChargingStatus = null,}) {
  return _then(BatteryOptions(
display: null == display ? _self.display : display // ignore: cast_nullable_to_non_nullable
as BatteryDisplay,showChargingStatus: null == showChargingStatus ? _self.showChargingStatus : showChargingStatus // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class PhotoOptions implements WidgetOptions {
  const PhotoOptions({this.photoCount = 1,  List<String> photos = const <String>[],  String? $type}): _photos = photos,$type = $type ?? 'photo';
  factory PhotoOptions.fromJson(Map<String, dynamic> json) => _$PhotoOptionsFromJson(json);

@JsonKey() final  int photoCount;
/// File names of the user's chosen photos inside the widget photo
/// directory (never paths or library identifiers). Empty means "not
/// chosen yet": widgets show placeholders.
 final  List<String> _photos;
/// File names of the user's chosen photos inside the widget photo
/// directory (never paths or library identifiers). Empty means "not
/// chosen yet": widgets show placeholders.
@JsonKey() List<String> get photos {
  if (_photos is EqualUnmodifiableListView) return _photos;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_photos);
}


@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoOptionsCopyWith<PhotoOptions> get copyWith => _$PhotoOptionsCopyWithImpl<PhotoOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhotoOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoOptions&&(identical(other.photoCount, photoCount) || other.photoCount == photoCount)&&const DeepCollectionEquality().equals(other.photos, _photos));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,photoCount,const DeepCollectionEquality().hash(_photos));
}

@override
String toString() {
    return 'WidgetOptions.photo(photoCount: $photoCount, photos: $photos)';
}


}

/// @nodoc
abstract mixin class $PhotoOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $PhotoOptionsCopyWith(PhotoOptions value, $Res Function(PhotoOptions) _then) = _$PhotoOptionsCopyWithImpl;
@useResult
$Res call({
 int photoCount, List<String> photos
});




}
/// @nodoc
class _$PhotoOptionsCopyWithImpl<$Res>
    implements $PhotoOptionsCopyWith<$Res> {
  _$PhotoOptionsCopyWithImpl(this._self, this._then);

  final PhotoOptions _self;
  final $Res Function(PhotoOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? photoCount = null,Object? photos = null,}) {
  return _then(PhotoOptions(
photoCount: null == photoCount ? _self.photoCount : photoCount // ignore: cast_nullable_to_non_nullable
as int,photos: null == photos ? _self._photos : photos // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

/// @nodoc
@JsonSerializable()

class QuoteOptions implements WidgetOptions {
  const QuoteOptions({this.showAuthor = true, this.rotateDaily = true,  String? $type}): $type = $type ?? 'quote';
  factory QuoteOptions.fromJson(Map<String, dynamic> json) => _$QuoteOptionsFromJson(json);

@JsonKey() final  bool showAuthor;
@JsonKey() final  bool rotateDaily;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuoteOptionsCopyWith<QuoteOptions> get copyWith => _$QuoteOptionsCopyWithImpl<QuoteOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuoteOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is QuoteOptions&&(identical(other.showAuthor, showAuthor) || other.showAuthor == showAuthor)&&(identical(other.rotateDaily, rotateDaily) || other.rotateDaily == rotateDaily));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,showAuthor,rotateDaily);
}

@override
String toString() {
    return 'WidgetOptions.quote(showAuthor: $showAuthor, rotateDaily: $rotateDaily)';
}


}

/// @nodoc
abstract mixin class $QuoteOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $QuoteOptionsCopyWith(QuoteOptions value, $Res Function(QuoteOptions) _then) = _$QuoteOptionsCopyWithImpl;
@useResult
$Res call({
 bool showAuthor, bool rotateDaily
});




}
/// @nodoc
class _$QuoteOptionsCopyWithImpl<$Res>
    implements $QuoteOptionsCopyWith<$Res> {
  _$QuoteOptionsCopyWithImpl(this._self, this._then);

  final QuoteOptions _self;
  final $Res Function(QuoteOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? showAuthor = null,Object? rotateDaily = null,}) {
  return _then(QuoteOptions(
showAuthor: null == showAuthor ? _self.showAuthor : showAuthor // ignore: cast_nullable_to_non_nullable
as bool,rotateDaily: null == rotateDaily ? _self.rotateDaily : rotateDaily // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MusicOptions implements WidgetOptions {
  const MusicOptions({this.showArtwork = true, this.showControls = true,  String? $type}): $type = $type ?? 'music';
  factory MusicOptions.fromJson(Map<String, dynamic> json) => _$MusicOptionsFromJson(json);

@JsonKey() final  bool showArtwork;
@JsonKey() final  bool showControls;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MusicOptionsCopyWith<MusicOptions> get copyWith => _$MusicOptionsCopyWithImpl<MusicOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MusicOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MusicOptions&&(identical(other.showArtwork, showArtwork) || other.showArtwork == showArtwork)&&(identical(other.showControls, showControls) || other.showControls == showControls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,showArtwork,showControls);
}

@override
String toString() {
    return 'WidgetOptions.music(showArtwork: $showArtwork, showControls: $showControls)';
}


}

/// @nodoc
abstract mixin class $MusicOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $MusicOptionsCopyWith(MusicOptions value, $Res Function(MusicOptions) _then) = _$MusicOptionsCopyWithImpl;
@useResult
$Res call({
 bool showArtwork, bool showControls
});




}
/// @nodoc
class _$MusicOptionsCopyWithImpl<$Res>
    implements $MusicOptionsCopyWith<$Res> {
  _$MusicOptionsCopyWithImpl(this._self, this._then);

  final MusicOptions _self;
  final $Res Function(MusicOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? showArtwork = null,Object? showControls = null,}) {
  return _then(MusicOptions(
showArtwork: null == showArtwork ? _self.showArtwork : showArtwork // ignore: cast_nullable_to_non_nullable
as bool,showControls: null == showControls ? _self.showControls : showControls // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class FitnessOptions implements WidgetOptions {
  const FitnessOptions({this.dailyGoal = 8000, this.showProgress = true,  String? $type}): $type = $type ?? 'fitness';
  factory FitnessOptions.fromJson(Map<String, dynamic> json) => _$FitnessOptionsFromJson(json);

@JsonKey() final  int dailyGoal;
@JsonKey() final  bool showProgress;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FitnessOptionsCopyWith<FitnessOptions> get copyWith => _$FitnessOptionsCopyWithImpl<FitnessOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FitnessOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is FitnessOptions&&(identical(other.dailyGoal, dailyGoal) || other.dailyGoal == dailyGoal)&&(identical(other.showProgress, showProgress) || other.showProgress == showProgress));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,dailyGoal,showProgress);
}

@override
String toString() {
    return 'WidgetOptions.fitness(dailyGoal: $dailyGoal, showProgress: $showProgress)';
}


}

/// @nodoc
abstract mixin class $FitnessOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $FitnessOptionsCopyWith(FitnessOptions value, $Res Function(FitnessOptions) _then) = _$FitnessOptionsCopyWithImpl;
@useResult
$Res call({
 int dailyGoal, bool showProgress
});




}
/// @nodoc
class _$FitnessOptionsCopyWithImpl<$Res>
    implements $FitnessOptionsCopyWith<$Res> {
  _$FitnessOptionsCopyWithImpl(this._self, this._then);

  final FitnessOptions _self;
  final $Res Function(FitnessOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? dailyGoal = null,Object? showProgress = null,}) {
  return _then(FitnessOptions(
dailyGoal: null == dailyGoal ? _self.dailyGoal : dailyGoal // ignore: cast_nullable_to_non_nullable
as int,showProgress: null == showProgress ? _self.showProgress : showProgress // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SystemOptions implements WidgetOptions {
  const SystemOptions({this.showLabels = true,  String? $type}): $type = $type ?? 'system';
  factory SystemOptions.fromJson(Map<String, dynamic> json) => _$SystemOptionsFromJson(json);

@JsonKey() final  bool showLabels;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SystemOptionsCopyWith<SystemOptions> get copyWith => _$SystemOptionsCopyWithImpl<SystemOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SystemOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SystemOptions&&(identical(other.showLabels, showLabels) || other.showLabels == showLabels));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,showLabels);
}

@override
String toString() {
    return 'WidgetOptions.system(showLabels: $showLabels)';
}


}

/// @nodoc
abstract mixin class $SystemOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $SystemOptionsCopyWith(SystemOptions value, $Res Function(SystemOptions) _then) = _$SystemOptionsCopyWithImpl;
@useResult
$Res call({
 bool showLabels
});




}
/// @nodoc
class _$SystemOptionsCopyWithImpl<$Res>
    implements $SystemOptionsCopyWith<$Res> {
  _$SystemOptionsCopyWithImpl(this._self, this._then);

  final SystemOptions _self;
  final $Res Function(SystemOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? showLabels = null,}) {
  return _then(SystemOptions(
showLabels: null == showLabels ? _self.showLabels : showLabels // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class CountdownOptions implements WidgetOptions {
  const CountdownOptions({this.title = '', this.targetDate = '',  String? $type}): $type = $type ?? 'countdown';
  factory CountdownOptions.fromJson(Map<String, dynamic> json) => _$CountdownOptionsFromJson(json);

@JsonKey() final  String title;
/// Target day as `yyyy-MM-dd`. Empty means "next New Year's Day".
@JsonKey() final  String targetDate;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CountdownOptionsCopyWith<CountdownOptions> get copyWith => _$CountdownOptionsCopyWithImpl<CountdownOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CountdownOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CountdownOptions&&(identical(other.title, title) || other.title == title)&&(identical(other.targetDate, targetDate) || other.targetDate == targetDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,targetDate);
}

@override
String toString() {
    return 'WidgetOptions.countdown(title: $title, targetDate: $targetDate)';
}


}

/// @nodoc
abstract mixin class $CountdownOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $CountdownOptionsCopyWith(CountdownOptions value, $Res Function(CountdownOptions) _then) = _$CountdownOptionsCopyWithImpl;
@useResult
$Res call({
 String title, String targetDate
});




}
/// @nodoc
class _$CountdownOptionsCopyWithImpl<$Res>
    implements $CountdownOptionsCopyWith<$Res> {
  _$CountdownOptionsCopyWithImpl(this._self, this._then);

  final CountdownOptions _self;
  final $Res Function(CountdownOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? title = null,Object? targetDate = null,}) {
  return _then(CountdownOptions(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,targetDate: null == targetDate ? _self.targetDate : targetDate // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class CompassOptions implements WidgetOptions {
  const CompassOptions({this.showDegrees = true,  String? $type}): $type = $type ?? 'compass';
  factory CompassOptions.fromJson(Map<String, dynamic> json) => _$CompassOptionsFromJson(json);

@JsonKey() final  bool showDegrees;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CompassOptionsCopyWith<CompassOptions> get copyWith => _$CompassOptionsCopyWithImpl<CompassOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CompassOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CompassOptions&&(identical(other.showDegrees, showDegrees) || other.showDegrees == showDegrees));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,showDegrees);
}

@override
String toString() {
    return 'WidgetOptions.compass(showDegrees: $showDegrees)';
}


}

/// @nodoc
abstract mixin class $CompassOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $CompassOptionsCopyWith(CompassOptions value, $Res Function(CompassOptions) _then) = _$CompassOptionsCopyWithImpl;
@useResult
$Res call({
 bool showDegrees
});




}
/// @nodoc
class _$CompassOptionsCopyWithImpl<$Res>
    implements $CompassOptionsCopyWith<$Res> {
  _$CompassOptionsCopyWithImpl(this._self, this._then);

  final CompassOptions _self;
  final $Res Function(CompassOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? showDegrees = null,}) {
  return _then(CompassOptions(
showDegrees: null == showDegrees ? _self.showDegrees : showDegrees // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class NotesOptions implements WidgetOptions {
  const NotesOptions({this.text = '',  String? $type}): $type = $type ?? 'notes';
  factory NotesOptions.fromJson(Map<String, dynamic> json) => _$NotesOptionsFromJson(json);

@JsonKey() final  String text;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotesOptionsCopyWith<NotesOptions> get copyWith => _$NotesOptionsCopyWithImpl<NotesOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NotesOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is NotesOptions&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text);
}

@override
String toString() {
    return 'WidgetOptions.notes(text: $text)';
}


}

/// @nodoc
abstract mixin class $NotesOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $NotesOptionsCopyWith(NotesOptions value, $Res Function(NotesOptions) _then) = _$NotesOptionsCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$NotesOptionsCopyWithImpl<$Res>
    implements $NotesOptionsCopyWith<$Res> {
  _$NotesOptionsCopyWithImpl(this._self, this._then);

  final NotesOptions _self;
  final $Res Function(NotesOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(NotesOptions(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
@JsonSerializable()

class ShortcutOptions implements WidgetOptions {
  const ShortcutOptions({this.label = '',  String? $type}): $type = $type ?? 'shortcut';
  factory ShortcutOptions.fromJson(Map<String, dynamic> json) => _$ShortcutOptionsFromJson(json);

@JsonKey() final  String label;

@JsonKey(name: 'kind')
final String $type;


/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ShortcutOptionsCopyWith<ShortcutOptions> get copyWith => _$ShortcutOptionsCopyWithImpl<ShortcutOptions>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ShortcutOptionsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ShortcutOptions&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,label);
}

@override
String toString() {
    return 'WidgetOptions.shortcut(label: $label)';
}


}

/// @nodoc
abstract mixin class $ShortcutOptionsCopyWith<$Res> implements $WidgetOptionsCopyWith<$Res> {
  factory $ShortcutOptionsCopyWith(ShortcutOptions value, $Res Function(ShortcutOptions) _then) = _$ShortcutOptionsCopyWithImpl;
@useResult
$Res call({
 String label
});




}
/// @nodoc
class _$ShortcutOptionsCopyWithImpl<$Res>
    implements $ShortcutOptionsCopyWith<$Res> {
  _$ShortcutOptionsCopyWithImpl(this._self, this._then);

  final ShortcutOptions _self;
  final $Res Function(ShortcutOptions) _then;

/// Create a copy of WidgetOptions
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? label = null,}) {
  return _then(ShortcutOptions(
label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
