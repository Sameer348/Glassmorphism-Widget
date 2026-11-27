// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'widget_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WidgetConfig {

 int get schemaVersion;/// Local instance id of this saved design.
 String get id;/// Catalog definition id this design was made from.
 String get widgetId; WidgetType get type; WidgetSize get size; String get name; GlassStyle get glass; WidgetColors get colors; WidgetTypography get typography; WidgetLayout get layout; WidgetOptions get options;@UtcDateTimeConverter() DateTime get updatedAt;
/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WidgetConfigCopyWith<WidgetConfig> get copyWith => _$WidgetConfigCopyWithImpl<WidgetConfig>(this as WidgetConfig, _$identity);

  /// Serializes this WidgetConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WidgetConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetConfig&&(identical(other.schemaVersion, _this.schemaVersion) || other.schemaVersion == _this.schemaVersion)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.widgetId, _this.widgetId) || other.widgetId == _this.widgetId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.glass, _this.glass) || other.glass == _this.glass)&&(identical(other.colors, _this.colors) || other.colors == _this.colors)&&(identical(other.typography, _this.typography) || other.typography == _this.typography)&&(identical(other.layout, _this.layout) || other.layout == _this.layout)&&(identical(other.options, _this.options) || other.options == _this.options)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WidgetConfig;
  return Object.hash(runtimeType,_this.schemaVersion,_this.id,_this.widgetId,_this.type,_this.size,_this.name,_this.glass,_this.colors,_this.typography,_this.layout,_this.options,_this.updatedAt);
}

@override
String toString() {
  final _this = this as WidgetConfig;
  return 'WidgetConfig(schemaVersion: ${_this.schemaVersion}, id: ${_this.id}, widgetId: ${_this.widgetId}, type: ${_this.type}, size: ${_this.size}, name: ${_this.name}, glass: ${_this.glass}, colors: ${_this.colors}, typography: ${_this.typography}, layout: ${_this.layout}, options: ${_this.options}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $WidgetConfigCopyWith<$Res>  {
  factory $WidgetConfigCopyWith(WidgetConfig value, $Res Function(WidgetConfig) _then) = _$WidgetConfigCopyWithImpl;
@useResult
$Res call({
 int schemaVersion, String id, String widgetId, WidgetType type, WidgetSize size, String name, GlassStyle glass, WidgetColors colors, WidgetTypography typography, WidgetLayout layout, WidgetOptions options,@UtcDateTimeConverter() DateTime updatedAt
});


$GlassStyleCopyWith<$Res> get glass;$WidgetColorsCopyWith<$Res> get colors;$WidgetTypographyCopyWith<$Res> get typography;$WidgetLayoutCopyWith<$Res> get layout;$WidgetOptionsCopyWith<$Res> get options;

}
/// @nodoc
class _$WidgetConfigCopyWithImpl<$Res>
    implements $WidgetConfigCopyWith<$Res> {
  _$WidgetConfigCopyWithImpl(this._self, this._then);

  final WidgetConfig _self;
  final $Res Function(WidgetConfig) _then;

/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? schemaVersion = null,Object? id = null,Object? widgetId = null,Object? type = null,Object? size = null,Object? name = null,Object? glass = null,Object? colors = null,Object? typography = null,Object? layout = null,Object? options = null,Object? updatedAt = null,}) {
  return _then(WidgetConfig(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,widgetId: null == widgetId ? _self.widgetId : widgetId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as WidgetType,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as WidgetSize,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,glass: null == glass ? _self.glass : glass // ignore: cast_nullable_to_non_nullable
as GlassStyle,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as WidgetColors,typography: null == typography ? _self.typography : typography // ignore: cast_nullable_to_non_nullable
as WidgetTypography,layout: null == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as WidgetLayout,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as WidgetOptions,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GlassStyleCopyWith<$Res> get glass {
  
  return $GlassStyleCopyWith<$Res>(_self.glass, (value) {
    return _then(_self.copyWith(glass: value));
  });
}/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetColorsCopyWith<$Res> get colors {
  
  return $WidgetColorsCopyWith<$Res>(_self.colors, (value) {
    return _then(_self.copyWith(colors: value));
  });
}/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetTypographyCopyWith<$Res> get typography {
  
  return $WidgetTypographyCopyWith<$Res>(_self.typography, (value) {
    return _then(_self.copyWith(typography: value));
  });
}/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetLayoutCopyWith<$Res> get layout {
  
  return $WidgetLayoutCopyWith<$Res>(_self.layout, (value) {
    return _then(_self.copyWith(layout: value));
  });
}/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetOptionsCopyWith<$Res> get options {
  
  return $WidgetOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}


/// Adds pattern-matching-related methods to [WidgetConfig].
extension WidgetConfigPatterns on WidgetConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WidgetConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WidgetConfig() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WidgetConfig value)  $default,){
final _that = this;
switch (_that) {
case _WidgetConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WidgetConfig value)?  $default,){
final _that = this;
switch (_that) {
case _WidgetConfig() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int schemaVersion,  String id,  String widgetId,  WidgetType type,  WidgetSize size,  String name,  GlassStyle glass,  WidgetColors colors,  WidgetTypography typography,  WidgetLayout layout,  WidgetOptions options, @UtcDateTimeConverter()  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WidgetConfig() when $default != null:
return $default(_that.schemaVersion,_that.id,_that.widgetId,_that.type,_that.size,_that.name,_that.glass,_that.colors,_that.typography,_that.layout,_that.options,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int schemaVersion,  String id,  String widgetId,  WidgetType type,  WidgetSize size,  String name,  GlassStyle glass,  WidgetColors colors,  WidgetTypography typography,  WidgetLayout layout,  WidgetOptions options, @UtcDateTimeConverter()  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _WidgetConfig():
return $default(_that.schemaVersion,_that.id,_that.widgetId,_that.type,_that.size,_that.name,_that.glass,_that.colors,_that.typography,_that.layout,_that.options,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int schemaVersion,  String id,  String widgetId,  WidgetType type,  WidgetSize size,  String name,  GlassStyle glass,  WidgetColors colors,  WidgetTypography typography,  WidgetLayout layout,  WidgetOptions options, @UtcDateTimeConverter()  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _WidgetConfig() when $default != null:
return $default(_that.schemaVersion,_that.id,_that.widgetId,_that.type,_that.size,_that.name,_that.glass,_that.colors,_that.typography,_that.layout,_that.options,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WidgetConfig implements WidgetConfig {
  const _WidgetConfig({required this.schemaVersion, required this.id, required this.widgetId, required this.type, required this.size, required this.name, this.glass = const GlassStyle(), this.colors = const WidgetColors(), this.typography = const WidgetTypography(), this.layout = const WidgetLayout(), required this.options, @UtcDateTimeConverter() required this.updatedAt});
  factory _WidgetConfig.fromJson(Map<String, dynamic> json) => _$WidgetConfigFromJson(json);

@override final  int schemaVersion;
/// Local instance id of this saved design.
@override final  String id;
/// Catalog definition id this design was made from.
@override final  String widgetId;
@override final  WidgetType type;
@override final  WidgetSize size;
@override final  String name;
@override@JsonKey() final  GlassStyle glass;
@override@JsonKey() final  WidgetColors colors;
@override@JsonKey() final  WidgetTypography typography;
@override@JsonKey() final  WidgetLayout layout;
@override final  WidgetOptions options;
@override@UtcDateTimeConverter() final  DateTime updatedAt;

/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WidgetConfigCopyWith<_WidgetConfig> get copyWith => __$WidgetConfigCopyWithImpl<_WidgetConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WidgetConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WidgetConfig&&(identical(other.schemaVersion, schemaVersion) || other.schemaVersion == schemaVersion)&&(identical(other.id, id) || other.id == id)&&(identical(other.widgetId, widgetId) || other.widgetId == widgetId)&&(identical(other.type, type) || other.type == type)&&(identical(other.size, size) || other.size == size)&&(identical(other.name, name) || other.name == name)&&(identical(other.glass, glass) || other.glass == glass)&&(identical(other.colors, colors) || other.colors == colors)&&(identical(other.typography, typography) || other.typography == typography)&&(identical(other.layout, layout) || other.layout == layout)&&(identical(other.options, options) || other.options == options)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,schemaVersion,id,widgetId,type,size,name,glass,colors,typography,layout,options,updatedAt);
}

@override
String toString() {
    return 'WidgetConfig(schemaVersion: $schemaVersion, id: $id, widgetId: $widgetId, type: $type, size: $size, name: $name, glass: $glass, colors: $colors, typography: $typography, layout: $layout, options: $options, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$WidgetConfigCopyWith<$Res> implements $WidgetConfigCopyWith<$Res> {
  factory _$WidgetConfigCopyWith(_WidgetConfig value, $Res Function(_WidgetConfig) _then) = __$WidgetConfigCopyWithImpl;
@override @useResult
$Res call({
 int schemaVersion, String id, String widgetId, WidgetType type, WidgetSize size, String name, GlassStyle glass, WidgetColors colors, WidgetTypography typography, WidgetLayout layout, WidgetOptions options,@UtcDateTimeConverter() DateTime updatedAt
});


@override $GlassStyleCopyWith<$Res> get glass;@override $WidgetColorsCopyWith<$Res> get colors;@override $WidgetTypographyCopyWith<$Res> get typography;@override $WidgetLayoutCopyWith<$Res> get layout;@override $WidgetOptionsCopyWith<$Res> get options;

}
/// @nodoc
class __$WidgetConfigCopyWithImpl<$Res>
    implements _$WidgetConfigCopyWith<$Res> {
  __$WidgetConfigCopyWithImpl(this._self, this._then);

  final _WidgetConfig _self;
  final $Res Function(_WidgetConfig) _then;

/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? schemaVersion = null,Object? id = null,Object? widgetId = null,Object? type = null,Object? size = null,Object? name = null,Object? glass = null,Object? colors = null,Object? typography = null,Object? layout = null,Object? options = null,Object? updatedAt = null,}) {
  return _then(_WidgetConfig(
schemaVersion: null == schemaVersion ? _self.schemaVersion : schemaVersion // ignore: cast_nullable_to_non_nullable
as int,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,widgetId: null == widgetId ? _self.widgetId : widgetId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as WidgetType,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as WidgetSize,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,glass: null == glass ? _self.glass : glass // ignore: cast_nullable_to_non_nullable
as GlassStyle,colors: null == colors ? _self.colors : colors // ignore: cast_nullable_to_non_nullable
as WidgetColors,typography: null == typography ? _self.typography : typography // ignore: cast_nullable_to_non_nullable
as WidgetTypography,layout: null == layout ? _self.layout : layout // ignore: cast_nullable_to_non_nullable
as WidgetLayout,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as WidgetOptions,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$GlassStyleCopyWith<$Res> get glass {
  
  return $GlassStyleCopyWith<$Res>(_self.glass, (value) {
    return _then(_self.copyWith(glass: value));
  });
}/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetColorsCopyWith<$Res> get colors {
  
  return $WidgetColorsCopyWith<$Res>(_self.colors, (value) {
    return _then(_self.copyWith(colors: value));
  });
}/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetTypographyCopyWith<$Res> get typography {
  
  return $WidgetTypographyCopyWith<$Res>(_self.typography, (value) {
    return _then(_self.copyWith(typography: value));
  });
}/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetLayoutCopyWith<$Res> get layout {
  
  return $WidgetLayoutCopyWith<$Res>(_self.layout, (value) {
    return _then(_self.copyWith(layout: value));
  });
}/// Create a copy of WidgetConfig
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$WidgetOptionsCopyWith<$Res> get options {
  
  return $WidgetOptionsCopyWith<$Res>(_self.options, (value) {
    return _then(_self.copyWith(options: value));
  });
}
}

// dart format on
