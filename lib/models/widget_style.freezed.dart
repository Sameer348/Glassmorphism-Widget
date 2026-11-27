// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'widget_style.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GlassStyle {

@ColorHexConverter() Color get tint; double get opacity; double get blur; bool get borderEnabled; double get borderOpacity; double get borderWidth; double get cornerRadius; bool get shadowEnabled; double get shadowOpacity; bool get gradientEnabled;@ColorHexConverter() Color get gradientColor;
/// Create a copy of GlassStyle
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GlassStyleCopyWith<GlassStyle> get copyWith => _$GlassStyleCopyWithImpl<GlassStyle>(this as GlassStyle, _$identity);

  /// Serializes this GlassStyle to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as GlassStyle;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GlassStyle&&(identical(other.tint, _this.tint) || other.tint == _this.tint)&&(identical(other.opacity, _this.opacity) || other.opacity == _this.opacity)&&(identical(other.blur, _this.blur) || other.blur == _this.blur)&&(identical(other.borderEnabled, _this.borderEnabled) || other.borderEnabled == _this.borderEnabled)&&(identical(other.borderOpacity, _this.borderOpacity) || other.borderOpacity == _this.borderOpacity)&&(identical(other.borderWidth, _this.borderWidth) || other.borderWidth == _this.borderWidth)&&(identical(other.cornerRadius, _this.cornerRadius) || other.cornerRadius == _this.cornerRadius)&&(identical(other.shadowEnabled, _this.shadowEnabled) || other.shadowEnabled == _this.shadowEnabled)&&(identical(other.shadowOpacity, _this.shadowOpacity) || other.shadowOpacity == _this.shadowOpacity)&&(identical(other.gradientEnabled, _this.gradientEnabled) || other.gradientEnabled == _this.gradientEnabled)&&(identical(other.gradientColor, _this.gradientColor) || other.gradientColor == _this.gradientColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as GlassStyle;
  return Object.hash(runtimeType,_this.tint,_this.opacity,_this.blur,_this.borderEnabled,_this.borderOpacity,_this.borderWidth,_this.cornerRadius,_this.shadowEnabled,_this.shadowOpacity,_this.gradientEnabled,_this.gradientColor);
}

@override
String toString() {
  final _this = this as GlassStyle;
  return 'GlassStyle(tint: ${_this.tint}, opacity: ${_this.opacity}, blur: ${_this.blur}, borderEnabled: ${_this.borderEnabled}, borderOpacity: ${_this.borderOpacity}, borderWidth: ${_this.borderWidth}, cornerRadius: ${_this.cornerRadius}, shadowEnabled: ${_this.shadowEnabled}, shadowOpacity: ${_this.shadowOpacity}, gradientEnabled: ${_this.gradientEnabled}, gradientColor: ${_this.gradientColor})';
}


}

/// @nodoc
abstract mixin class $GlassStyleCopyWith<$Res>  {
  factory $GlassStyleCopyWith(GlassStyle value, $Res Function(GlassStyle) _then) = _$GlassStyleCopyWithImpl;
@useResult
$Res call({
@ColorHexConverter() Color tint, double opacity, double blur, bool borderEnabled, double borderOpacity, double borderWidth, double cornerRadius, bool shadowEnabled, double shadowOpacity, bool gradientEnabled,@ColorHexConverter() Color gradientColor
});




}
/// @nodoc
class _$GlassStyleCopyWithImpl<$Res>
    implements $GlassStyleCopyWith<$Res> {
  _$GlassStyleCopyWithImpl(this._self, this._then);

  final GlassStyle _self;
  final $Res Function(GlassStyle) _then;

/// Create a copy of GlassStyle
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tint = null,Object? opacity = null,Object? blur = null,Object? borderEnabled = null,Object? borderOpacity = null,Object? borderWidth = null,Object? cornerRadius = null,Object? shadowEnabled = null,Object? shadowOpacity = null,Object? gradientEnabled = null,Object? gradientColor = null,}) {
  return _then(GlassStyle(
tint: null == tint ? _self.tint : tint // ignore: cast_nullable_to_non_nullable
as Color,opacity: null == opacity ? _self.opacity : opacity // ignore: cast_nullable_to_non_nullable
as double,blur: null == blur ? _self.blur : blur // ignore: cast_nullable_to_non_nullable
as double,borderEnabled: null == borderEnabled ? _self.borderEnabled : borderEnabled // ignore: cast_nullable_to_non_nullable
as bool,borderOpacity: null == borderOpacity ? _self.borderOpacity : borderOpacity // ignore: cast_nullable_to_non_nullable
as double,borderWidth: null == borderWidth ? _self.borderWidth : borderWidth // ignore: cast_nullable_to_non_nullable
as double,cornerRadius: null == cornerRadius ? _self.cornerRadius : cornerRadius // ignore: cast_nullable_to_non_nullable
as double,shadowEnabled: null == shadowEnabled ? _self.shadowEnabled : shadowEnabled // ignore: cast_nullable_to_non_nullable
as bool,shadowOpacity: null == shadowOpacity ? _self.shadowOpacity : shadowOpacity // ignore: cast_nullable_to_non_nullable
as double,gradientEnabled: null == gradientEnabled ? _self.gradientEnabled : gradientEnabled // ignore: cast_nullable_to_non_nullable
as bool,gradientColor: null == gradientColor ? _self.gradientColor : gradientColor // ignore: cast_nullable_to_non_nullable
as Color,
  ));
}

}


/// Adds pattern-matching-related methods to [GlassStyle].
extension GlassStylePatterns on GlassStyle {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GlassStyle value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GlassStyle() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GlassStyle value)  $default,){
final _that = this;
switch (_that) {
case _GlassStyle():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GlassStyle value)?  $default,){
final _that = this;
switch (_that) {
case _GlassStyle() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@ColorHexConverter()  Color tint,  double opacity,  double blur,  bool borderEnabled,  double borderOpacity,  double borderWidth,  double cornerRadius,  bool shadowEnabled,  double shadowOpacity,  bool gradientEnabled, @ColorHexConverter()  Color gradientColor)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GlassStyle() when $default != null:
return $default(_that.tint,_that.opacity,_that.blur,_that.borderEnabled,_that.borderOpacity,_that.borderWidth,_that.cornerRadius,_that.shadowEnabled,_that.shadowOpacity,_that.gradientEnabled,_that.gradientColor);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@ColorHexConverter()  Color tint,  double opacity,  double blur,  bool borderEnabled,  double borderOpacity,  double borderWidth,  double cornerRadius,  bool shadowEnabled,  double shadowOpacity,  bool gradientEnabled, @ColorHexConverter()  Color gradientColor)  $default,) {final _that = this;
switch (_that) {
case _GlassStyle():
return $default(_that.tint,_that.opacity,_that.blur,_that.borderEnabled,_that.borderOpacity,_that.borderWidth,_that.cornerRadius,_that.shadowEnabled,_that.shadowOpacity,_that.gradientEnabled,_that.gradientColor);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@ColorHexConverter()  Color tint,  double opacity,  double blur,  bool borderEnabled,  double borderOpacity,  double borderWidth,  double cornerRadius,  bool shadowEnabled,  double shadowOpacity,  bool gradientEnabled, @ColorHexConverter()  Color gradientColor)?  $default,) {final _that = this;
switch (_that) {
case _GlassStyle() when $default != null:
return $default(_that.tint,_that.opacity,_that.blur,_that.borderEnabled,_that.borderOpacity,_that.borderWidth,_that.cornerRadius,_that.shadowEnabled,_that.shadowOpacity,_that.gradientEnabled,_that.gradientColor);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _GlassStyle implements GlassStyle {
  const _GlassStyle({@ColorHexConverter() this.tint = const Color(0xFFFFFFFF), this.opacity = 0.16, this.blur = 20, this.borderEnabled = true, this.borderOpacity = 0.22, this.borderWidth = 1, this.cornerRadius = 24, this.shadowEnabled = true, this.shadowOpacity = 0.18, this.gradientEnabled = false, @ColorHexConverter() this.gradientColor = const Color(0xFF8B6CFF)});
  factory _GlassStyle.fromJson(Map<String, dynamic> json) => _$GlassStyleFromJson(json);

@override@JsonKey()@ColorHexConverter() final  Color tint;
@override@JsonKey() final  double opacity;
@override@JsonKey() final  double blur;
@override@JsonKey() final  bool borderEnabled;
@override@JsonKey() final  double borderOpacity;
@override@JsonKey() final  double borderWidth;
@override@JsonKey() final  double cornerRadius;
@override@JsonKey() final  bool shadowEnabled;
@override@JsonKey() final  double shadowOpacity;
@override@JsonKey() final  bool gradientEnabled;
@override@JsonKey()@ColorHexConverter() final  Color gradientColor;

/// Create a copy of GlassStyle
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GlassStyleCopyWith<_GlassStyle> get copyWith => __$GlassStyleCopyWithImpl<_GlassStyle>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$GlassStyleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GlassStyle&&(identical(other.tint, tint) || other.tint == tint)&&(identical(other.opacity, opacity) || other.opacity == opacity)&&(identical(other.blur, blur) || other.blur == blur)&&(identical(other.borderEnabled, borderEnabled) || other.borderEnabled == borderEnabled)&&(identical(other.borderOpacity, borderOpacity) || other.borderOpacity == borderOpacity)&&(identical(other.borderWidth, borderWidth) || other.borderWidth == borderWidth)&&(identical(other.cornerRadius, cornerRadius) || other.cornerRadius == cornerRadius)&&(identical(other.shadowEnabled, shadowEnabled) || other.shadowEnabled == shadowEnabled)&&(identical(other.shadowOpacity, shadowOpacity) || other.shadowOpacity == shadowOpacity)&&(identical(other.gradientEnabled, gradientEnabled) || other.gradientEnabled == gradientEnabled)&&(identical(other.gradientColor, gradientColor) || other.gradientColor == gradientColor));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,tint,opacity,blur,borderEnabled,borderOpacity,borderWidth,cornerRadius,shadowEnabled,shadowOpacity,gradientEnabled,gradientColor);
}

@override
String toString() {
    return 'GlassStyle(tint: $tint, opacity: $opacity, blur: $blur, borderEnabled: $borderEnabled, borderOpacity: $borderOpacity, borderWidth: $borderWidth, cornerRadius: $cornerRadius, shadowEnabled: $shadowEnabled, shadowOpacity: $shadowOpacity, gradientEnabled: $gradientEnabled, gradientColor: $gradientColor)';
}


}

/// @nodoc
abstract mixin class _$GlassStyleCopyWith<$Res> implements $GlassStyleCopyWith<$Res> {
  factory _$GlassStyleCopyWith(_GlassStyle value, $Res Function(_GlassStyle) _then) = __$GlassStyleCopyWithImpl;
@override @useResult
$Res call({
@ColorHexConverter() Color tint, double opacity, double blur, bool borderEnabled, double borderOpacity, double borderWidth, double cornerRadius, bool shadowEnabled, double shadowOpacity, bool gradientEnabled,@ColorHexConverter() Color gradientColor
});




}
/// @nodoc
class __$GlassStyleCopyWithImpl<$Res>
    implements _$GlassStyleCopyWith<$Res> {
  __$GlassStyleCopyWithImpl(this._self, this._then);

  final _GlassStyle _self;
  final $Res Function(_GlassStyle) _then;

/// Create a copy of GlassStyle
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tint = null,Object? opacity = null,Object? blur = null,Object? borderEnabled = null,Object? borderOpacity = null,Object? borderWidth = null,Object? cornerRadius = null,Object? shadowEnabled = null,Object? shadowOpacity = null,Object? gradientEnabled = null,Object? gradientColor = null,}) {
  return _then(_GlassStyle(
tint: null == tint ? _self.tint : tint // ignore: cast_nullable_to_non_nullable
as Color,opacity: null == opacity ? _self.opacity : opacity // ignore: cast_nullable_to_non_nullable
as double,blur: null == blur ? _self.blur : blur // ignore: cast_nullable_to_non_nullable
as double,borderEnabled: null == borderEnabled ? _self.borderEnabled : borderEnabled // ignore: cast_nullable_to_non_nullable
as bool,borderOpacity: null == borderOpacity ? _self.borderOpacity : borderOpacity // ignore: cast_nullable_to_non_nullable
as double,borderWidth: null == borderWidth ? _self.borderWidth : borderWidth // ignore: cast_nullable_to_non_nullable
as double,cornerRadius: null == cornerRadius ? _self.cornerRadius : cornerRadius // ignore: cast_nullable_to_non_nullable
as double,shadowEnabled: null == shadowEnabled ? _self.shadowEnabled : shadowEnabled // ignore: cast_nullable_to_non_nullable
as bool,shadowOpacity: null == shadowOpacity ? _self.shadowOpacity : shadowOpacity // ignore: cast_nullable_to_non_nullable
as double,gradientEnabled: null == gradientEnabled ? _self.gradientEnabled : gradientEnabled // ignore: cast_nullable_to_non_nullable
as bool,gradientColor: null == gradientColor ? _self.gradientColor : gradientColor // ignore: cast_nullable_to_non_nullable
as Color,
  ));
}


}


/// @nodoc
mixin _$WidgetColors {

@ColorHexConverter() Color get text;@ColorHexConverter() Color get secondaryText;@ColorHexConverter() Color get accent;
/// Create a copy of WidgetColors
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WidgetColorsCopyWith<WidgetColors> get copyWith => _$WidgetColorsCopyWithImpl<WidgetColors>(this as WidgetColors, _$identity);

  /// Serializes this WidgetColors to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WidgetColors;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetColors&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.secondaryText, _this.secondaryText) || other.secondaryText == _this.secondaryText)&&(identical(other.accent, _this.accent) || other.accent == _this.accent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WidgetColors;
  return Object.hash(runtimeType,_this.text,_this.secondaryText,_this.accent);
}

@override
String toString() {
  final _this = this as WidgetColors;
  return 'WidgetColors(text: ${_this.text}, secondaryText: ${_this.secondaryText}, accent: ${_this.accent})';
}


}

/// @nodoc
abstract mixin class $WidgetColorsCopyWith<$Res>  {
  factory $WidgetColorsCopyWith(WidgetColors value, $Res Function(WidgetColors) _then) = _$WidgetColorsCopyWithImpl;
@useResult
$Res call({
@ColorHexConverter() Color text,@ColorHexConverter() Color secondaryText,@ColorHexConverter() Color accent
});




}
/// @nodoc
class _$WidgetColorsCopyWithImpl<$Res>
    implements $WidgetColorsCopyWith<$Res> {
  _$WidgetColorsCopyWithImpl(this._self, this._then);

  final WidgetColors _self;
  final $Res Function(WidgetColors) _then;

/// Create a copy of WidgetColors
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,Object? secondaryText = null,Object? accent = null,}) {
  return _then(WidgetColors(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as Color,secondaryText: null == secondaryText ? _self.secondaryText : secondaryText // ignore: cast_nullable_to_non_nullable
as Color,accent: null == accent ? _self.accent : accent // ignore: cast_nullable_to_non_nullable
as Color,
  ));
}

}


/// Adds pattern-matching-related methods to [WidgetColors].
extension WidgetColorsPatterns on WidgetColors {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WidgetColors value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WidgetColors() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WidgetColors value)  $default,){
final _that = this;
switch (_that) {
case _WidgetColors():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WidgetColors value)?  $default,){
final _that = this;
switch (_that) {
case _WidgetColors() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@ColorHexConverter()  Color text, @ColorHexConverter()  Color secondaryText, @ColorHexConverter()  Color accent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WidgetColors() when $default != null:
return $default(_that.text,_that.secondaryText,_that.accent);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@ColorHexConverter()  Color text, @ColorHexConverter()  Color secondaryText, @ColorHexConverter()  Color accent)  $default,) {final _that = this;
switch (_that) {
case _WidgetColors():
return $default(_that.text,_that.secondaryText,_that.accent);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@ColorHexConverter()  Color text, @ColorHexConverter()  Color secondaryText, @ColorHexConverter()  Color accent)?  $default,) {final _that = this;
switch (_that) {
case _WidgetColors() when $default != null:
return $default(_that.text,_that.secondaryText,_that.accent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WidgetColors implements WidgetColors {
  const _WidgetColors({@ColorHexConverter() this.text = const Color(0xFFFFFFFF), @ColorHexConverter() this.secondaryText = const Color(0xB3FFFFFF), @ColorHexConverter() this.accent = const Color(0xFF8B6CFF)});
  factory _WidgetColors.fromJson(Map<String, dynamic> json) => _$WidgetColorsFromJson(json);

@override@JsonKey()@ColorHexConverter() final  Color text;
@override@JsonKey()@ColorHexConverter() final  Color secondaryText;
@override@JsonKey()@ColorHexConverter() final  Color accent;

/// Create a copy of WidgetColors
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WidgetColorsCopyWith<_WidgetColors> get copyWith => __$WidgetColorsCopyWithImpl<_WidgetColors>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WidgetColorsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WidgetColors&&(identical(other.text, text) || other.text == text)&&(identical(other.secondaryText, secondaryText) || other.secondaryText == secondaryText)&&(identical(other.accent, accent) || other.accent == accent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,text,secondaryText,accent);
}

@override
String toString() {
    return 'WidgetColors(text: $text, secondaryText: $secondaryText, accent: $accent)';
}


}

/// @nodoc
abstract mixin class _$WidgetColorsCopyWith<$Res> implements $WidgetColorsCopyWith<$Res> {
  factory _$WidgetColorsCopyWith(_WidgetColors value, $Res Function(_WidgetColors) _then) = __$WidgetColorsCopyWithImpl;
@override @useResult
$Res call({
@ColorHexConverter() Color text,@ColorHexConverter() Color secondaryText,@ColorHexConverter() Color accent
});




}
/// @nodoc
class __$WidgetColorsCopyWithImpl<$Res>
    implements _$WidgetColorsCopyWith<$Res> {
  __$WidgetColorsCopyWithImpl(this._self, this._then);

  final _WidgetColors _self;
  final $Res Function(_WidgetColors) _then;

/// Create a copy of WidgetColors
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,Object? secondaryText = null,Object? accent = null,}) {
  return _then(_WidgetColors(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as Color,secondaryText: null == secondaryText ? _self.secondaryText : secondaryText // ignore: cast_nullable_to_non_nullable
as Color,accent: null == accent ? _self.accent : accent // ignore: cast_nullable_to_non_nullable
as Color,
  ));
}


}


/// @nodoc
mixin _$WidgetTypography {

 WidgetFont get font; WidgetFontWeight get weight; double get scale;
/// Create a copy of WidgetTypography
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WidgetTypographyCopyWith<WidgetTypography> get copyWith => _$WidgetTypographyCopyWithImpl<WidgetTypography>(this as WidgetTypography, _$identity);

  /// Serializes this WidgetTypography to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WidgetTypography;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetTypography&&(identical(other.font, _this.font) || other.font == _this.font)&&(identical(other.weight, _this.weight) || other.weight == _this.weight)&&(identical(other.scale, _this.scale) || other.scale == _this.scale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WidgetTypography;
  return Object.hash(runtimeType,_this.font,_this.weight,_this.scale);
}

@override
String toString() {
  final _this = this as WidgetTypography;
  return 'WidgetTypography(font: ${_this.font}, weight: ${_this.weight}, scale: ${_this.scale})';
}


}

/// @nodoc
abstract mixin class $WidgetTypographyCopyWith<$Res>  {
  factory $WidgetTypographyCopyWith(WidgetTypography value, $Res Function(WidgetTypography) _then) = _$WidgetTypographyCopyWithImpl;
@useResult
$Res call({
 WidgetFont font, WidgetFontWeight weight, double scale
});




}
/// @nodoc
class _$WidgetTypographyCopyWithImpl<$Res>
    implements $WidgetTypographyCopyWith<$Res> {
  _$WidgetTypographyCopyWithImpl(this._self, this._then);

  final WidgetTypography _self;
  final $Res Function(WidgetTypography) _then;

/// Create a copy of WidgetTypography
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? font = null,Object? weight = null,Object? scale = null,}) {
  return _then(WidgetTypography(
font: null == font ? _self.font : font // ignore: cast_nullable_to_non_nullable
as WidgetFont,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as WidgetFontWeight,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [WidgetTypography].
extension WidgetTypographyPatterns on WidgetTypography {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WidgetTypography value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WidgetTypography() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WidgetTypography value)  $default,){
final _that = this;
switch (_that) {
case _WidgetTypography():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WidgetTypography value)?  $default,){
final _that = this;
switch (_that) {
case _WidgetTypography() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WidgetFont font,  WidgetFontWeight weight,  double scale)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WidgetTypography() when $default != null:
return $default(_that.font,_that.weight,_that.scale);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WidgetFont font,  WidgetFontWeight weight,  double scale)  $default,) {final _that = this;
switch (_that) {
case _WidgetTypography():
return $default(_that.font,_that.weight,_that.scale);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WidgetFont font,  WidgetFontWeight weight,  double scale)?  $default,) {final _that = this;
switch (_that) {
case _WidgetTypography() when $default != null:
return $default(_that.font,_that.weight,_that.scale);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WidgetTypography implements WidgetTypography {
  const _WidgetTypography({this.font = WidgetFont.system, this.weight = WidgetFontWeight.regular, this.scale = 1.0});
  factory _WidgetTypography.fromJson(Map<String, dynamic> json) => _$WidgetTypographyFromJson(json);

@override@JsonKey() final  WidgetFont font;
@override@JsonKey() final  WidgetFontWeight weight;
@override@JsonKey() final  double scale;

/// Create a copy of WidgetTypography
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WidgetTypographyCopyWith<_WidgetTypography> get copyWith => __$WidgetTypographyCopyWithImpl<_WidgetTypography>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WidgetTypographyToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WidgetTypography&&(identical(other.font, font) || other.font == font)&&(identical(other.weight, weight) || other.weight == weight)&&(identical(other.scale, scale) || other.scale == scale));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,font,weight,scale);
}

@override
String toString() {
    return 'WidgetTypography(font: $font, weight: $weight, scale: $scale)';
}


}

/// @nodoc
abstract mixin class _$WidgetTypographyCopyWith<$Res> implements $WidgetTypographyCopyWith<$Res> {
  factory _$WidgetTypographyCopyWith(_WidgetTypography value, $Res Function(_WidgetTypography) _then) = __$WidgetTypographyCopyWithImpl;
@override @useResult
$Res call({
 WidgetFont font, WidgetFontWeight weight, double scale
});




}
/// @nodoc
class __$WidgetTypographyCopyWithImpl<$Res>
    implements _$WidgetTypographyCopyWith<$Res> {
  __$WidgetTypographyCopyWithImpl(this._self, this._then);

  final _WidgetTypography _self;
  final $Res Function(_WidgetTypography) _then;

/// Create a copy of WidgetTypography
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? font = null,Object? weight = null,Object? scale = null,}) {
  return _then(_WidgetTypography(
font: null == font ? _self.font : font // ignore: cast_nullable_to_non_nullable
as WidgetFont,weight: null == weight ? _self.weight : weight // ignore: cast_nullable_to_non_nullable
as WidgetFontWeight,scale: null == scale ? _self.scale : scale // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$WidgetLayout {

 WidgetAlignment get alignment; double get padding; WidgetIconStyle get iconStyle; LayoutStyle get style;
/// Create a copy of WidgetLayout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WidgetLayoutCopyWith<WidgetLayout> get copyWith => _$WidgetLayoutCopyWithImpl<WidgetLayout>(this as WidgetLayout, _$identity);

  /// Serializes this WidgetLayout to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WidgetLayout;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WidgetLayout&&(identical(other.alignment, _this.alignment) || other.alignment == _this.alignment)&&(identical(other.padding, _this.padding) || other.padding == _this.padding)&&(identical(other.iconStyle, _this.iconStyle) || other.iconStyle == _this.iconStyle)&&(identical(other.style, _this.style) || other.style == _this.style));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WidgetLayout;
  return Object.hash(runtimeType,_this.alignment,_this.padding,_this.iconStyle,_this.style);
}

@override
String toString() {
  final _this = this as WidgetLayout;
  return 'WidgetLayout(alignment: ${_this.alignment}, padding: ${_this.padding}, iconStyle: ${_this.iconStyle}, style: ${_this.style})';
}


}

/// @nodoc
abstract mixin class $WidgetLayoutCopyWith<$Res>  {
  factory $WidgetLayoutCopyWith(WidgetLayout value, $Res Function(WidgetLayout) _then) = _$WidgetLayoutCopyWithImpl;
@useResult
$Res call({
 WidgetAlignment alignment, double padding, WidgetIconStyle iconStyle, LayoutStyle style
});




}
/// @nodoc
class _$WidgetLayoutCopyWithImpl<$Res>
    implements $WidgetLayoutCopyWith<$Res> {
  _$WidgetLayoutCopyWithImpl(this._self, this._then);

  final WidgetLayout _self;
  final $Res Function(WidgetLayout) _then;

/// Create a copy of WidgetLayout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? alignment = null,Object? padding = null,Object? iconStyle = null,Object? style = null,}) {
  return _then(WidgetLayout(
alignment: null == alignment ? _self.alignment : alignment // ignore: cast_nullable_to_non_nullable
as WidgetAlignment,padding: null == padding ? _self.padding : padding // ignore: cast_nullable_to_non_nullable
as double,iconStyle: null == iconStyle ? _self.iconStyle : iconStyle // ignore: cast_nullable_to_non_nullable
as WidgetIconStyle,style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as LayoutStyle,
  ));
}

}


/// Adds pattern-matching-related methods to [WidgetLayout].
extension WidgetLayoutPatterns on WidgetLayout {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WidgetLayout value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WidgetLayout() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WidgetLayout value)  $default,){
final _that = this;
switch (_that) {
case _WidgetLayout():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WidgetLayout value)?  $default,){
final _that = this;
switch (_that) {
case _WidgetLayout() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( WidgetAlignment alignment,  double padding,  WidgetIconStyle iconStyle,  LayoutStyle style)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WidgetLayout() when $default != null:
return $default(_that.alignment,_that.padding,_that.iconStyle,_that.style);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( WidgetAlignment alignment,  double padding,  WidgetIconStyle iconStyle,  LayoutStyle style)  $default,) {final _that = this;
switch (_that) {
case _WidgetLayout():
return $default(_that.alignment,_that.padding,_that.iconStyle,_that.style);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( WidgetAlignment alignment,  double padding,  WidgetIconStyle iconStyle,  LayoutStyle style)?  $default,) {final _that = this;
switch (_that) {
case _WidgetLayout() when $default != null:
return $default(_that.alignment,_that.padding,_that.iconStyle,_that.style);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WidgetLayout implements WidgetLayout {
  const _WidgetLayout({this.alignment = WidgetAlignment.start, this.padding = 16, this.iconStyle = WidgetIconStyle.outlined, this.style = LayoutStyle.standard});
  factory _WidgetLayout.fromJson(Map<String, dynamic> json) => _$WidgetLayoutFromJson(json);

@override@JsonKey() final  WidgetAlignment alignment;
@override@JsonKey() final  double padding;
@override@JsonKey() final  WidgetIconStyle iconStyle;
@override@JsonKey() final  LayoutStyle style;

/// Create a copy of WidgetLayout
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WidgetLayoutCopyWith<_WidgetLayout> get copyWith => __$WidgetLayoutCopyWithImpl<_WidgetLayout>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WidgetLayoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WidgetLayout&&(identical(other.alignment, alignment) || other.alignment == alignment)&&(identical(other.padding, padding) || other.padding == padding)&&(identical(other.iconStyle, iconStyle) || other.iconStyle == iconStyle)&&(identical(other.style, style) || other.style == style));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,alignment,padding,iconStyle,style);
}

@override
String toString() {
    return 'WidgetLayout(alignment: $alignment, padding: $padding, iconStyle: $iconStyle, style: $style)';
}


}

/// @nodoc
abstract mixin class _$WidgetLayoutCopyWith<$Res> implements $WidgetLayoutCopyWith<$Res> {
  factory _$WidgetLayoutCopyWith(_WidgetLayout value, $Res Function(_WidgetLayout) _then) = __$WidgetLayoutCopyWithImpl;
@override @useResult
$Res call({
 WidgetAlignment alignment, double padding, WidgetIconStyle iconStyle, LayoutStyle style
});




}
/// @nodoc
class __$WidgetLayoutCopyWithImpl<$Res>
    implements _$WidgetLayoutCopyWith<$Res> {
  __$WidgetLayoutCopyWithImpl(this._self, this._then);

  final _WidgetLayout _self;
  final $Res Function(_WidgetLayout) _then;

/// Create a copy of WidgetLayout
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? alignment = null,Object? padding = null,Object? iconStyle = null,Object? style = null,}) {
  return _then(_WidgetLayout(
alignment: null == alignment ? _self.alignment : alignment // ignore: cast_nullable_to_non_nullable
as WidgetAlignment,padding: null == padding ? _self.padding : padding // ignore: cast_nullable_to_non_nullable
as double,iconStyle: null == iconStyle ? _self.iconStyle : iconStyle // ignore: cast_nullable_to_non_nullable
as WidgetIconStyle,style: null == style ? _self.style : style // ignore: cast_nullable_to_non_nullable
as LayoutStyle,
  ));
}


}

// dart format on
