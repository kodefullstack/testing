// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'database_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DatabaseFailure {

 String get message;
/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DatabaseFailureCopyWith<DatabaseFailure> get copyWith => _$DatabaseFailureCopyWithImpl<DatabaseFailure>(this as DatabaseFailure, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DatabaseFailure&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class $DatabaseFailureCopyWith<$Res>  {
  factory $DatabaseFailureCopyWith(DatabaseFailure value, $Res Function(DatabaseFailure) _then) = _$DatabaseFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$DatabaseFailureCopyWithImpl<$Res>
    implements $DatabaseFailureCopyWith<$Res> {
  _$DatabaseFailureCopyWithImpl(this._self, this._then);

  final DatabaseFailure _self;
  final $Res Function(DatabaseFailure) _then;

/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [DatabaseFailure].
extension DatabaseFailurePatterns on DatabaseFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _InsertError value)?  insertError,TResult Function( _UpdateError value)?  updateError,TResult Function( _DeleteError value)?  deleteError,TResult Function( _QueryError value)?  queryError,TResult Function( _OpenError value)?  openError,TResult Function( _ConstraintViolation value)?  constraintViolation,TResult Function( _Unknown value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InsertError() when insertError != null:
return insertError(_that);case _UpdateError() when updateError != null:
return updateError(_that);case _DeleteError() when deleteError != null:
return deleteError(_that);case _QueryError() when queryError != null:
return queryError(_that);case _OpenError() when openError != null:
return openError(_that);case _ConstraintViolation() when constraintViolation != null:
return constraintViolation(_that);case _Unknown() when unknown != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _InsertError value)  insertError,required TResult Function( _UpdateError value)  updateError,required TResult Function( _DeleteError value)  deleteError,required TResult Function( _QueryError value)  queryError,required TResult Function( _OpenError value)  openError,required TResult Function( _ConstraintViolation value)  constraintViolation,required TResult Function( _Unknown value)  unknown,}){
final _that = this;
switch (_that) {
case _InsertError():
return insertError(_that);case _UpdateError():
return updateError(_that);case _DeleteError():
return deleteError(_that);case _QueryError():
return queryError(_that);case _OpenError():
return openError(_that);case _ConstraintViolation():
return constraintViolation(_that);case _Unknown():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _InsertError value)?  insertError,TResult? Function( _UpdateError value)?  updateError,TResult? Function( _DeleteError value)?  deleteError,TResult? Function( _QueryError value)?  queryError,TResult? Function( _OpenError value)?  openError,TResult? Function( _ConstraintViolation value)?  constraintViolation,TResult? Function( _Unknown value)?  unknown,}){
final _that = this;
switch (_that) {
case _InsertError() when insertError != null:
return insertError(_that);case _UpdateError() when updateError != null:
return updateError(_that);case _DeleteError() when deleteError != null:
return deleteError(_that);case _QueryError() when queryError != null:
return queryError(_that);case _OpenError() when openError != null:
return openError(_that);case _ConstraintViolation() when constraintViolation != null:
return constraintViolation(_that);case _Unknown() when unknown != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String message)?  insertError,TResult Function( String message)?  updateError,TResult Function( String message)?  deleteError,TResult Function( String message)?  queryError,TResult Function( String message)?  openError,TResult Function( String message)?  constraintViolation,TResult Function( String message)?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InsertError() when insertError != null:
return insertError(_that.message);case _UpdateError() when updateError != null:
return updateError(_that.message);case _DeleteError() when deleteError != null:
return deleteError(_that.message);case _QueryError() when queryError != null:
return queryError(_that.message);case _OpenError() when openError != null:
return openError(_that.message);case _ConstraintViolation() when constraintViolation != null:
return constraintViolation(_that.message);case _Unknown() when unknown != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String message)  insertError,required TResult Function( String message)  updateError,required TResult Function( String message)  deleteError,required TResult Function( String message)  queryError,required TResult Function( String message)  openError,required TResult Function( String message)  constraintViolation,required TResult Function( String message)  unknown,}) {final _that = this;
switch (_that) {
case _InsertError():
return insertError(_that.message);case _UpdateError():
return updateError(_that.message);case _DeleteError():
return deleteError(_that.message);case _QueryError():
return queryError(_that.message);case _OpenError():
return openError(_that.message);case _ConstraintViolation():
return constraintViolation(_that.message);case _Unknown():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String message)?  insertError,TResult? Function( String message)?  updateError,TResult? Function( String message)?  deleteError,TResult? Function( String message)?  queryError,TResult? Function( String message)?  openError,TResult? Function( String message)?  constraintViolation,TResult? Function( String message)?  unknown,}) {final _that = this;
switch (_that) {
case _InsertError() when insertError != null:
return insertError(_that.message);case _UpdateError() when updateError != null:
return updateError(_that.message);case _DeleteError() when deleteError != null:
return deleteError(_that.message);case _QueryError() when queryError != null:
return queryError(_that.message);case _OpenError() when openError != null:
return openError(_that.message);case _ConstraintViolation() when constraintViolation != null:
return constraintViolation(_that.message);case _Unknown() when unknown != null:
return unknown(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _InsertError extends DatabaseFailure {
  const _InsertError(final  String message): super._(message);
  



/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InsertErrorCopyWith<_InsertError> get copyWith => __$InsertErrorCopyWithImpl<_InsertError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InsertError&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$InsertErrorCopyWith<$Res> implements $DatabaseFailureCopyWith<$Res> {
  factory _$InsertErrorCopyWith(_InsertError value, $Res Function(_InsertError) _then) = __$InsertErrorCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$InsertErrorCopyWithImpl<$Res>
    implements _$InsertErrorCopyWith<$Res> {
  __$InsertErrorCopyWithImpl(this._self, this._then);

  final _InsertError _self;
  final $Res Function(_InsertError) _then;

/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_InsertError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateError extends DatabaseFailure {
  const _UpdateError(final  String message): super._(message);
  



/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateErrorCopyWith<_UpdateError> get copyWith => __$UpdateErrorCopyWithImpl<_UpdateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateError&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$UpdateErrorCopyWith<$Res> implements $DatabaseFailureCopyWith<$Res> {
  factory _$UpdateErrorCopyWith(_UpdateError value, $Res Function(_UpdateError) _then) = __$UpdateErrorCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UpdateErrorCopyWithImpl<$Res>
    implements _$UpdateErrorCopyWith<$Res> {
  __$UpdateErrorCopyWithImpl(this._self, this._then);

  final _UpdateError _self;
  final $Res Function(_UpdateError) _then;

/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UpdateError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DeleteError extends DatabaseFailure {
  const _DeleteError(final  String message): super._(message);
  



/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteErrorCopyWith<_DeleteError> get copyWith => __$DeleteErrorCopyWithImpl<_DeleteError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteError&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$DeleteErrorCopyWith<$Res> implements $DatabaseFailureCopyWith<$Res> {
  factory _$DeleteErrorCopyWith(_DeleteError value, $Res Function(_DeleteError) _then) = __$DeleteErrorCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$DeleteErrorCopyWithImpl<$Res>
    implements _$DeleteErrorCopyWith<$Res> {
  __$DeleteErrorCopyWithImpl(this._self, this._then);

  final _DeleteError _self;
  final $Res Function(_DeleteError) _then;

/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_DeleteError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _QueryError extends DatabaseFailure {
  const _QueryError(final  String message): super._(message);
  



/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QueryErrorCopyWith<_QueryError> get copyWith => __$QueryErrorCopyWithImpl<_QueryError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _QueryError&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$QueryErrorCopyWith<$Res> implements $DatabaseFailureCopyWith<$Res> {
  factory _$QueryErrorCopyWith(_QueryError value, $Res Function(_QueryError) _then) = __$QueryErrorCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$QueryErrorCopyWithImpl<$Res>
    implements _$QueryErrorCopyWith<$Res> {
  __$QueryErrorCopyWithImpl(this._self, this._then);

  final _QueryError _self;
  final $Res Function(_QueryError) _then;

/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_QueryError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OpenError extends DatabaseFailure {
  const _OpenError(final  String message): super._(message);
  



/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenErrorCopyWith<_OpenError> get copyWith => __$OpenErrorCopyWithImpl<_OpenError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenError&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$OpenErrorCopyWith<$Res> implements $DatabaseFailureCopyWith<$Res> {
  factory _$OpenErrorCopyWith(_OpenError value, $Res Function(_OpenError) _then) = __$OpenErrorCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$OpenErrorCopyWithImpl<$Res>
    implements _$OpenErrorCopyWith<$Res> {
  __$OpenErrorCopyWithImpl(this._self, this._then);

  final _OpenError _self;
  final $Res Function(_OpenError) _then;

/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_OpenError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ConstraintViolation extends DatabaseFailure {
  const _ConstraintViolation(final  String message): super._(message);
  



/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConstraintViolationCopyWith<_ConstraintViolation> get copyWith => __$ConstraintViolationCopyWithImpl<_ConstraintViolation>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConstraintViolation&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$ConstraintViolationCopyWith<$Res> implements $DatabaseFailureCopyWith<$Res> {
  factory _$ConstraintViolationCopyWith(_ConstraintViolation value, $Res Function(_ConstraintViolation) _then) = __$ConstraintViolationCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ConstraintViolationCopyWithImpl<$Res>
    implements _$ConstraintViolationCopyWith<$Res> {
  __$ConstraintViolationCopyWithImpl(this._self, this._then);

  final _ConstraintViolation _self;
  final $Res Function(_ConstraintViolation) _then;

/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ConstraintViolation(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Unknown extends DatabaseFailure {
  const _Unknown(final  String message): super._(message);
  



/// Create a copy of DatabaseFailure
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
abstract mixin class _$UnknownCopyWith<$Res> implements $DatabaseFailureCopyWith<$Res> {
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

/// Create a copy of DatabaseFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Unknown(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
