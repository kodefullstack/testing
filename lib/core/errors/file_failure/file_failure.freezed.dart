// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'file_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$FileFailure {

 String get message;
/// Create a copy of FileFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FileFailureCopyWith<FileFailure> get copyWith => _$FileFailureCopyWithImpl<FileFailure>(this as FileFailure, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FileFailure&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class $FileFailureCopyWith<$Res>  {
  factory $FileFailureCopyWith(FileFailure value, $Res Function(FileFailure) _then) = _$FileFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$FileFailureCopyWithImpl<$Res>
    implements $FileFailureCopyWith<$Res> {
  _$FileFailureCopyWithImpl(this._self, this._then);

  final FileFailure _self;
  final $Res Function(FileFailure) _then;

/// Create a copy of FileFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FileFailure].
extension FileFailurePatterns on FileFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _NotFound value)?  notFound,TResult Function( _PermissionDenied value)?  permissionDenied,TResult Function( _UnsupportedFormat value)?  unsupportedFormat,TResult Function( _TooLarge value)?  tooLarge,TResult Function( _Unknown value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotFound() when notFound != null:
return notFound(_that);case _PermissionDenied() when permissionDenied != null:
return permissionDenied(_that);case _UnsupportedFormat() when unsupportedFormat != null:
return unsupportedFormat(_that);case _TooLarge() when tooLarge != null:
return tooLarge(_that);case _Unknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _NotFound value)  notFound,required TResult Function( _PermissionDenied value)  permissionDenied,required TResult Function( _UnsupportedFormat value)  unsupportedFormat,required TResult Function( _TooLarge value)  tooLarge,required TResult Function( _Unknown value)  unknown,}){
final _that = this;
switch (_that) {
case _NotFound():
return notFound(_that);case _PermissionDenied():
return permissionDenied(_that);case _UnsupportedFormat():
return unsupportedFormat(_that);case _TooLarge():
return tooLarge(_that);case _Unknown():
return unknown(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _NotFound value)?  notFound,TResult? Function( _PermissionDenied value)?  permissionDenied,TResult? Function( _UnsupportedFormat value)?  unsupportedFormat,TResult? Function( _TooLarge value)?  tooLarge,TResult? Function( _Unknown value)?  unknown,}){
final _that = this;
switch (_that) {
case _NotFound() when notFound != null:
return notFound(_that);case _PermissionDenied() when permissionDenied != null:
return permissionDenied(_that);case _UnsupportedFormat() when unsupportedFormat != null:
return unsupportedFormat(_that);case _TooLarge() when tooLarge != null:
return tooLarge(_that);case _Unknown() when unknown != null:
return unknown(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String message)?  notFound,TResult Function( String message)?  permissionDenied,TResult Function( String message)?  unsupportedFormat,TResult Function( String message)?  tooLarge,TResult Function( String message)?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotFound() when notFound != null:
return notFound(_that.message);case _PermissionDenied() when permissionDenied != null:
return permissionDenied(_that.message);case _UnsupportedFormat() when unsupportedFormat != null:
return unsupportedFormat(_that.message);case _TooLarge() when tooLarge != null:
return tooLarge(_that.message);case _Unknown() when unknown != null:
return unknown(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String message)  notFound,required TResult Function( String message)  permissionDenied,required TResult Function( String message)  unsupportedFormat,required TResult Function( String message)  tooLarge,required TResult Function( String message)  unknown,}) {final _that = this;
switch (_that) {
case _NotFound():
return notFound(_that.message);case _PermissionDenied():
return permissionDenied(_that.message);case _UnsupportedFormat():
return unsupportedFormat(_that.message);case _TooLarge():
return tooLarge(_that.message);case _Unknown():
return unknown(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String message)?  notFound,TResult? Function( String message)?  permissionDenied,TResult? Function( String message)?  unsupportedFormat,TResult? Function( String message)?  tooLarge,TResult? Function( String message)?  unknown,}) {final _that = this;
switch (_that) {
case _NotFound() when notFound != null:
return notFound(_that.message);case _PermissionDenied() when permissionDenied != null:
return permissionDenied(_that.message);case _UnsupportedFormat() when unsupportedFormat != null:
return unsupportedFormat(_that.message);case _TooLarge() when tooLarge != null:
return tooLarge(_that.message);case _Unknown() when unknown != null:
return unknown(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _NotFound extends FileFailure {
  const _NotFound(final  String message): super._(message);
  



/// Create a copy of FileFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotFoundCopyWith<_NotFound> get copyWith => __$NotFoundCopyWithImpl<_NotFound>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotFound&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$NotFoundCopyWith<$Res> implements $FileFailureCopyWith<$Res> {
  factory _$NotFoundCopyWith(_NotFound value, $Res Function(_NotFound) _then) = __$NotFoundCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$NotFoundCopyWithImpl<$Res>
    implements _$NotFoundCopyWith<$Res> {
  __$NotFoundCopyWithImpl(this._self, this._then);

  final _NotFound _self;
  final $Res Function(_NotFound) _then;

/// Create a copy of FileFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_NotFound(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PermissionDenied extends FileFailure {
  const _PermissionDenied(final  String message): super._(message);
  



/// Create a copy of FileFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PermissionDeniedCopyWith<_PermissionDenied> get copyWith => __$PermissionDeniedCopyWithImpl<_PermissionDenied>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PermissionDenied&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$PermissionDeniedCopyWith<$Res> implements $FileFailureCopyWith<$Res> {
  factory _$PermissionDeniedCopyWith(_PermissionDenied value, $Res Function(_PermissionDenied) _then) = __$PermissionDeniedCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$PermissionDeniedCopyWithImpl<$Res>
    implements _$PermissionDeniedCopyWith<$Res> {
  __$PermissionDeniedCopyWithImpl(this._self, this._then);

  final _PermissionDenied _self;
  final $Res Function(_PermissionDenied) _then;

/// Create a copy of FileFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_PermissionDenied(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UnsupportedFormat extends FileFailure {
  const _UnsupportedFormat(final  String message): super._(message);
  



/// Create a copy of FileFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnsupportedFormatCopyWith<_UnsupportedFormat> get copyWith => __$UnsupportedFormatCopyWithImpl<_UnsupportedFormat>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnsupportedFormat&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$UnsupportedFormatCopyWith<$Res> implements $FileFailureCopyWith<$Res> {
  factory _$UnsupportedFormatCopyWith(_UnsupportedFormat value, $Res Function(_UnsupportedFormat) _then) = __$UnsupportedFormatCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UnsupportedFormatCopyWithImpl<$Res>
    implements _$UnsupportedFormatCopyWith<$Res> {
  __$UnsupportedFormatCopyWithImpl(this._self, this._then);

  final _UnsupportedFormat _self;
  final $Res Function(_UnsupportedFormat) _then;

/// Create a copy of FileFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UnsupportedFormat(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _TooLarge extends FileFailure {
  const _TooLarge(final  String message): super._(message);
  



/// Create a copy of FileFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TooLargeCopyWith<_TooLarge> get copyWith => __$TooLargeCopyWithImpl<_TooLarge>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TooLarge&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$TooLargeCopyWith<$Res> implements $FileFailureCopyWith<$Res> {
  factory _$TooLargeCopyWith(_TooLarge value, $Res Function(_TooLarge) _then) = __$TooLargeCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$TooLargeCopyWithImpl<$Res>
    implements _$TooLargeCopyWith<$Res> {
  __$TooLargeCopyWithImpl(this._self, this._then);

  final _TooLarge _self;
  final $Res Function(_TooLarge) _then;

/// Create a copy of FileFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_TooLarge(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Unknown extends FileFailure {
  const _Unknown(final  String message): super._(message);
  



/// Create a copy of FileFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnknownCopyWith<_Unknown> get copyWith => __$UnknownCopyWithImpl<_Unknown>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Unknown&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$UnknownCopyWith<$Res> implements $FileFailureCopyWith<$Res> {
  factory _$UnknownCopyWith(_Unknown value, $Res Function(_Unknown) _then) = __$UnknownCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UnknownCopyWithImpl<$Res>
    implements _$UnknownCopyWith<$Res> {
  __$UnknownCopyWithImpl(this._self, this._then);

  final _Unknown _self;
  final $Res Function(_Unknown) _then;

/// Create a copy of FileFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Unknown(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
