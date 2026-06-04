// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'theme_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ThemeState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ThemeState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ThemeState()';
}


}

/// @nodoc
class $ThemeStateCopyWith<$Res>  {
$ThemeStateCopyWith(ThemeState _, $Res Function(ThemeState) __);
}


/// Adds pattern-matching-related methods to [ThemeState].
extension ThemeStatePatterns on ThemeState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _ThemeInitial value)?  initial,TResult Function( _ThemeLoading value)?  loading,TResult Function( _ThemeConfigured value)?  configured,TResult Function( _ThemeError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ThemeInitial() when initial != null:
return initial(_that);case _ThemeLoading() when loading != null:
return loading(_that);case _ThemeConfigured() when configured != null:
return configured(_that);case _ThemeError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _ThemeInitial value)  initial,required TResult Function( _ThemeLoading value)  loading,required TResult Function( _ThemeConfigured value)  configured,required TResult Function( _ThemeError value)  error,}){
final _that = this;
switch (_that) {
case _ThemeInitial():
return initial(_that);case _ThemeLoading():
return loading(_that);case _ThemeConfigured():
return configured(_that);case _ThemeError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _ThemeInitial value)?  initial,TResult? Function( _ThemeLoading value)?  loading,TResult? Function( _ThemeConfigured value)?  configured,TResult? Function( _ThemeError value)?  error,}){
final _that = this;
switch (_that) {
case _ThemeInitial() when initial != null:
return initial(_that);case _ThemeLoading() when loading != null:
return loading(_that);case _ThemeConfigured() when configured != null:
return configured(_that);case _ThemeError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( ThemeConfigEntity config,  ThemeData themeData,  List<Color> harmonyColors,  ThemeConfigured configured)?  configured,TResult Function( String message)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ThemeInitial() when initial != null:
return initial();case _ThemeLoading() when loading != null:
return loading();case _ThemeConfigured() when configured != null:
return configured(_that.config,_that.themeData,_that.harmonyColors,_that.configured);case _ThemeError() when error != null:
return error(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( ThemeConfigEntity config,  ThemeData themeData,  List<Color> harmonyColors,  ThemeConfigured configured)  configured,required TResult Function( String message)  error,}) {final _that = this;
switch (_that) {
case _ThemeInitial():
return initial();case _ThemeLoading():
return loading();case _ThemeConfigured():
return configured(_that.config,_that.themeData,_that.harmonyColors,_that.configured);case _ThemeError():
return error(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( ThemeConfigEntity config,  ThemeData themeData,  List<Color> harmonyColors,  ThemeConfigured configured)?  configured,TResult? Function( String message)?  error,}) {final _that = this;
switch (_that) {
case _ThemeInitial() when initial != null:
return initial();case _ThemeLoading() when loading != null:
return loading();case _ThemeConfigured() when configured != null:
return configured(_that.config,_that.themeData,_that.harmonyColors,_that.configured);case _ThemeError() when error != null:
return error(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _ThemeInitial implements ThemeState {
  const _ThemeInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThemeInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ThemeState.initial()';
}


}




/// @nodoc


class _ThemeLoading implements ThemeState {
  const _ThemeLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThemeLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ThemeState.loading()';
}


}




/// @nodoc


class _ThemeConfigured implements ThemeState {
  const _ThemeConfigured({required this.config, required this.themeData, required final  List<Color> harmonyColors, this.configured = ThemeConfigured.currentTheme}): _harmonyColors = harmonyColors;
  

 final  ThemeConfigEntity config;
 final  ThemeData themeData;
 final  List<Color> _harmonyColors;
 List<Color> get harmonyColors {
  if (_harmonyColors is EqualUnmodifiableListView) return _harmonyColors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_harmonyColors);
}

@JsonKey() final  ThemeConfigured configured;

/// Create a copy of ThemeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ThemeConfiguredCopyWith<_ThemeConfigured> get copyWith => __$ThemeConfiguredCopyWithImpl<_ThemeConfigured>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThemeConfigured&&(identical(other.config, config) || other.config == config)&&(identical(other.themeData, themeData) || other.themeData == themeData)&&const DeepCollectionEquality().equals(other._harmonyColors, _harmonyColors)&&(identical(other.configured, configured) || other.configured == configured));
}


@override
int get hashCode => Object.hash(runtimeType,config,themeData,const DeepCollectionEquality().hash(_harmonyColors),configured);

@override
String toString() {
  return 'ThemeState.configured(config: $config, themeData: $themeData, harmonyColors: $harmonyColors, configured: $configured)';
}


}

/// @nodoc
abstract mixin class _$ThemeConfiguredCopyWith<$Res> implements $ThemeStateCopyWith<$Res> {
  factory _$ThemeConfiguredCopyWith(_ThemeConfigured value, $Res Function(_ThemeConfigured) _then) = __$ThemeConfiguredCopyWithImpl;
@useResult
$Res call({
 ThemeConfigEntity config, ThemeData themeData, List<Color> harmonyColors, ThemeConfigured configured
});




}
/// @nodoc
class __$ThemeConfiguredCopyWithImpl<$Res>
    implements _$ThemeConfiguredCopyWith<$Res> {
  __$ThemeConfiguredCopyWithImpl(this._self, this._then);

  final _ThemeConfigured _self;
  final $Res Function(_ThemeConfigured) _then;

/// Create a copy of ThemeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? config = null,Object? themeData = null,Object? harmonyColors = null,Object? configured = null,}) {
  return _then(_ThemeConfigured(
config: null == config ? _self.config : config // ignore: cast_nullable_to_non_nullable
as ThemeConfigEntity,themeData: null == themeData ? _self.themeData : themeData // ignore: cast_nullable_to_non_nullable
as ThemeData,harmonyColors: null == harmonyColors ? _self._harmonyColors : harmonyColors // ignore: cast_nullable_to_non_nullable
as List<Color>,configured: null == configured ? _self.configured : configured // ignore: cast_nullable_to_non_nullable
as ThemeConfigured,
  ));
}


}

/// @nodoc


class _ThemeError implements ThemeState {
  const _ThemeError(this.message);
  

 final  String message;

/// Create a copy of ThemeState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ThemeErrorCopyWith<_ThemeError> get copyWith => __$ThemeErrorCopyWithImpl<_ThemeError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ThemeError&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'ThemeState.error(message: $message)';
}


}

/// @nodoc
abstract mixin class _$ThemeErrorCopyWith<$Res> implements $ThemeStateCopyWith<$Res> {
  factory _$ThemeErrorCopyWith(_ThemeError value, $Res Function(_ThemeError) _then) = __$ThemeErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ThemeErrorCopyWithImpl<$Res>
    implements _$ThemeErrorCopyWith<$Res> {
  __$ThemeErrorCopyWithImpl(this._self, this._then);

  final _ThemeError _self;
  final $Res Function(_ThemeError) _then;

/// Create a copy of ThemeState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ThemeError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
