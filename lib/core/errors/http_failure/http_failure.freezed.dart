// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'http_failure.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HttpFailure {

 String get message;
/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HttpFailureCopyWith<HttpFailure> get copyWith => _$HttpFailureCopyWithImpl<HttpFailure>(this as HttpFailure, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HttpFailure&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class $HttpFailureCopyWith<$Res>  {
  factory $HttpFailureCopyWith(HttpFailure value, $Res Function(HttpFailure) _then) = _$HttpFailureCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$HttpFailureCopyWithImpl<$Res>
    implements $HttpFailureCopyWith<$Res> {
  _$HttpFailureCopyWithImpl(this._self, this._then);

  final HttpFailure _self;
  final $Res Function(HttpFailure) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,}) {
  return _then(_self.copyWith(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [HttpFailure].
extension HttpFailurePatterns on HttpFailure {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Ok value)?  ok,TResult Function( _Created value)?  created,TResult Function( _Accepted value)?  accepted,TResult Function( _NoContent value)?  noContent,TResult Function( _BadRequest value)?  badRequest,TResult Function( _UnAuthorized value)?  unAuthorized,TResult Function( _PaymentRequired value)?  paymentRequired,TResult Function( _Forbidden value)?  forbidden,TResult Function( _NotFound value)?  notFound,TResult Function( _MethodNotAllowed value)?  methodNotAllowed,TResult Function( _NotAcceptable value)?  notAcceptable,TResult Function( _ProxyAuthenticationRequired value)?  proxyAuthenticationRequired,TResult Function( _RequestTimeout value)?  requestTimeout,TResult Function( _Conflict value)?  conflict,TResult Function( _Gone value)?  gone,TResult Function( _LengthRequired value)?  lengthRequired,TResult Function( _PreconditionFailed value)?  preconditionFailed,TResult Function( _PayloadTooLarge value)?  payloadTooLarge,TResult Function( _UriTooLong value)?  uriTooLong,TResult Function( _UnsupportedMediaType value)?  unsupportedMediaType,TResult Function( _RangeNotSatisfiable value)?  rangeNotSatisfiable,TResult Function( _ExpectationFailed value)?  expectationFailed,TResult Function( _ImATeapot value)?  imATeapot,TResult Function( _UnprocessableEntity value)?  unprocessableEntity,TResult Function( _Locked value)?  locked,TResult Function( _FailedDependency value)?  failedDependency,TResult Function( _UpgradeRequired value)?  upgradeRequired,TResult Function( _PreconditionRequired value)?  preconditionRequired,TResult Function( _TooManyRequests value)?  tooManyRequests,TResult Function( _RequestHeaderFieldsTooLarge value)?  requestHeaderFieldsTooLarge,TResult Function( _UnavailableForLegalReasons value)?  unavailableForLegalReasons,TResult Function( _CertificateError value)?  certificateError,TResult Function( _InternalServerError value)?  internalServerError,TResult Function( _NotImplemented value)?  notImplemented,TResult Function( _BadGateway value)?  badGateway,TResult Function( _ServiceUnavailable value)?  serviceUnavailable,TResult Function( _GatewayTimeout value)?  gatewayTimeout,TResult Function( _HttpVersionNotSupported value)?  httpVersionNotSupported,TResult Function( _InsufficientStorage value)?  insufficientStorage,TResult Function( _LoopDetected value)?  loopDetected,TResult Function( _NotExtended value)?  notExtended,TResult Function( _NetworkAuthenticationRequired value)?  networkAuthenticationRequired,TResult Function( _SendTimeout value)?  sendTimeout,TResult Function( _ReceiveTimeout value)?  receiveTimeout,TResult Function( _RequestCancelled value)?  requestCancelled,TResult Function( _ConnectionError value)?  connectionError,TResult Function( _NoInternet value)?  noInternet,TResult Function( _ParsingError value)?  parsingError,TResult Function( _Unknown value)?  unknown,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Ok() when ok != null:
return ok(_that);case _Created() when created != null:
return created(_that);case _Accepted() when accepted != null:
return accepted(_that);case _NoContent() when noContent != null:
return noContent(_that);case _BadRequest() when badRequest != null:
return badRequest(_that);case _UnAuthorized() when unAuthorized != null:
return unAuthorized(_that);case _PaymentRequired() when paymentRequired != null:
return paymentRequired(_that);case _Forbidden() when forbidden != null:
return forbidden(_that);case _NotFound() when notFound != null:
return notFound(_that);case _MethodNotAllowed() when methodNotAllowed != null:
return methodNotAllowed(_that);case _NotAcceptable() when notAcceptable != null:
return notAcceptable(_that);case _ProxyAuthenticationRequired() when proxyAuthenticationRequired != null:
return proxyAuthenticationRequired(_that);case _RequestTimeout() when requestTimeout != null:
return requestTimeout(_that);case _Conflict() when conflict != null:
return conflict(_that);case _Gone() when gone != null:
return gone(_that);case _LengthRequired() when lengthRequired != null:
return lengthRequired(_that);case _PreconditionFailed() when preconditionFailed != null:
return preconditionFailed(_that);case _PayloadTooLarge() when payloadTooLarge != null:
return payloadTooLarge(_that);case _UriTooLong() when uriTooLong != null:
return uriTooLong(_that);case _UnsupportedMediaType() when unsupportedMediaType != null:
return unsupportedMediaType(_that);case _RangeNotSatisfiable() when rangeNotSatisfiable != null:
return rangeNotSatisfiable(_that);case _ExpectationFailed() when expectationFailed != null:
return expectationFailed(_that);case _ImATeapot() when imATeapot != null:
return imATeapot(_that);case _UnprocessableEntity() when unprocessableEntity != null:
return unprocessableEntity(_that);case _Locked() when locked != null:
return locked(_that);case _FailedDependency() when failedDependency != null:
return failedDependency(_that);case _UpgradeRequired() when upgradeRequired != null:
return upgradeRequired(_that);case _PreconditionRequired() when preconditionRequired != null:
return preconditionRequired(_that);case _TooManyRequests() when tooManyRequests != null:
return tooManyRequests(_that);case _RequestHeaderFieldsTooLarge() when requestHeaderFieldsTooLarge != null:
return requestHeaderFieldsTooLarge(_that);case _UnavailableForLegalReasons() when unavailableForLegalReasons != null:
return unavailableForLegalReasons(_that);case _CertificateError() when certificateError != null:
return certificateError(_that);case _InternalServerError() when internalServerError != null:
return internalServerError(_that);case _NotImplemented() when notImplemented != null:
return notImplemented(_that);case _BadGateway() when badGateway != null:
return badGateway(_that);case _ServiceUnavailable() when serviceUnavailable != null:
return serviceUnavailable(_that);case _GatewayTimeout() when gatewayTimeout != null:
return gatewayTimeout(_that);case _HttpVersionNotSupported() when httpVersionNotSupported != null:
return httpVersionNotSupported(_that);case _InsufficientStorage() when insufficientStorage != null:
return insufficientStorage(_that);case _LoopDetected() when loopDetected != null:
return loopDetected(_that);case _NotExtended() when notExtended != null:
return notExtended(_that);case _NetworkAuthenticationRequired() when networkAuthenticationRequired != null:
return networkAuthenticationRequired(_that);case _SendTimeout() when sendTimeout != null:
return sendTimeout(_that);case _ReceiveTimeout() when receiveTimeout != null:
return receiveTimeout(_that);case _RequestCancelled() when requestCancelled != null:
return requestCancelled(_that);case _ConnectionError() when connectionError != null:
return connectionError(_that);case _NoInternet() when noInternet != null:
return noInternet(_that);case _ParsingError() when parsingError != null:
return parsingError(_that);case _Unknown() when unknown != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Ok value)  ok,required TResult Function( _Created value)  created,required TResult Function( _Accepted value)  accepted,required TResult Function( _NoContent value)  noContent,required TResult Function( _BadRequest value)  badRequest,required TResult Function( _UnAuthorized value)  unAuthorized,required TResult Function( _PaymentRequired value)  paymentRequired,required TResult Function( _Forbidden value)  forbidden,required TResult Function( _NotFound value)  notFound,required TResult Function( _MethodNotAllowed value)  methodNotAllowed,required TResult Function( _NotAcceptable value)  notAcceptable,required TResult Function( _ProxyAuthenticationRequired value)  proxyAuthenticationRequired,required TResult Function( _RequestTimeout value)  requestTimeout,required TResult Function( _Conflict value)  conflict,required TResult Function( _Gone value)  gone,required TResult Function( _LengthRequired value)  lengthRequired,required TResult Function( _PreconditionFailed value)  preconditionFailed,required TResult Function( _PayloadTooLarge value)  payloadTooLarge,required TResult Function( _UriTooLong value)  uriTooLong,required TResult Function( _UnsupportedMediaType value)  unsupportedMediaType,required TResult Function( _RangeNotSatisfiable value)  rangeNotSatisfiable,required TResult Function( _ExpectationFailed value)  expectationFailed,required TResult Function( _ImATeapot value)  imATeapot,required TResult Function( _UnprocessableEntity value)  unprocessableEntity,required TResult Function( _Locked value)  locked,required TResult Function( _FailedDependency value)  failedDependency,required TResult Function( _UpgradeRequired value)  upgradeRequired,required TResult Function( _PreconditionRequired value)  preconditionRequired,required TResult Function( _TooManyRequests value)  tooManyRequests,required TResult Function( _RequestHeaderFieldsTooLarge value)  requestHeaderFieldsTooLarge,required TResult Function( _UnavailableForLegalReasons value)  unavailableForLegalReasons,required TResult Function( _CertificateError value)  certificateError,required TResult Function( _InternalServerError value)  internalServerError,required TResult Function( _NotImplemented value)  notImplemented,required TResult Function( _BadGateway value)  badGateway,required TResult Function( _ServiceUnavailable value)  serviceUnavailable,required TResult Function( _GatewayTimeout value)  gatewayTimeout,required TResult Function( _HttpVersionNotSupported value)  httpVersionNotSupported,required TResult Function( _InsufficientStorage value)  insufficientStorage,required TResult Function( _LoopDetected value)  loopDetected,required TResult Function( _NotExtended value)  notExtended,required TResult Function( _NetworkAuthenticationRequired value)  networkAuthenticationRequired,required TResult Function( _SendTimeout value)  sendTimeout,required TResult Function( _ReceiveTimeout value)  receiveTimeout,required TResult Function( _RequestCancelled value)  requestCancelled,required TResult Function( _ConnectionError value)  connectionError,required TResult Function( _NoInternet value)  noInternet,required TResult Function( _ParsingError value)  parsingError,required TResult Function( _Unknown value)  unknown,}){
final _that = this;
switch (_that) {
case _Ok():
return ok(_that);case _Created():
return created(_that);case _Accepted():
return accepted(_that);case _NoContent():
return noContent(_that);case _BadRequest():
return badRequest(_that);case _UnAuthorized():
return unAuthorized(_that);case _PaymentRequired():
return paymentRequired(_that);case _Forbidden():
return forbidden(_that);case _NotFound():
return notFound(_that);case _MethodNotAllowed():
return methodNotAllowed(_that);case _NotAcceptable():
return notAcceptable(_that);case _ProxyAuthenticationRequired():
return proxyAuthenticationRequired(_that);case _RequestTimeout():
return requestTimeout(_that);case _Conflict():
return conflict(_that);case _Gone():
return gone(_that);case _LengthRequired():
return lengthRequired(_that);case _PreconditionFailed():
return preconditionFailed(_that);case _PayloadTooLarge():
return payloadTooLarge(_that);case _UriTooLong():
return uriTooLong(_that);case _UnsupportedMediaType():
return unsupportedMediaType(_that);case _RangeNotSatisfiable():
return rangeNotSatisfiable(_that);case _ExpectationFailed():
return expectationFailed(_that);case _ImATeapot():
return imATeapot(_that);case _UnprocessableEntity():
return unprocessableEntity(_that);case _Locked():
return locked(_that);case _FailedDependency():
return failedDependency(_that);case _UpgradeRequired():
return upgradeRequired(_that);case _PreconditionRequired():
return preconditionRequired(_that);case _TooManyRequests():
return tooManyRequests(_that);case _RequestHeaderFieldsTooLarge():
return requestHeaderFieldsTooLarge(_that);case _UnavailableForLegalReasons():
return unavailableForLegalReasons(_that);case _CertificateError():
return certificateError(_that);case _InternalServerError():
return internalServerError(_that);case _NotImplemented():
return notImplemented(_that);case _BadGateway():
return badGateway(_that);case _ServiceUnavailable():
return serviceUnavailable(_that);case _GatewayTimeout():
return gatewayTimeout(_that);case _HttpVersionNotSupported():
return httpVersionNotSupported(_that);case _InsufficientStorage():
return insufficientStorage(_that);case _LoopDetected():
return loopDetected(_that);case _NotExtended():
return notExtended(_that);case _NetworkAuthenticationRequired():
return networkAuthenticationRequired(_that);case _SendTimeout():
return sendTimeout(_that);case _ReceiveTimeout():
return receiveTimeout(_that);case _RequestCancelled():
return requestCancelled(_that);case _ConnectionError():
return connectionError(_that);case _NoInternet():
return noInternet(_that);case _ParsingError():
return parsingError(_that);case _Unknown():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Ok value)?  ok,TResult? Function( _Created value)?  created,TResult? Function( _Accepted value)?  accepted,TResult? Function( _NoContent value)?  noContent,TResult? Function( _BadRequest value)?  badRequest,TResult? Function( _UnAuthorized value)?  unAuthorized,TResult? Function( _PaymentRequired value)?  paymentRequired,TResult? Function( _Forbidden value)?  forbidden,TResult? Function( _NotFound value)?  notFound,TResult? Function( _MethodNotAllowed value)?  methodNotAllowed,TResult? Function( _NotAcceptable value)?  notAcceptable,TResult? Function( _ProxyAuthenticationRequired value)?  proxyAuthenticationRequired,TResult? Function( _RequestTimeout value)?  requestTimeout,TResult? Function( _Conflict value)?  conflict,TResult? Function( _Gone value)?  gone,TResult? Function( _LengthRequired value)?  lengthRequired,TResult? Function( _PreconditionFailed value)?  preconditionFailed,TResult? Function( _PayloadTooLarge value)?  payloadTooLarge,TResult? Function( _UriTooLong value)?  uriTooLong,TResult? Function( _UnsupportedMediaType value)?  unsupportedMediaType,TResult? Function( _RangeNotSatisfiable value)?  rangeNotSatisfiable,TResult? Function( _ExpectationFailed value)?  expectationFailed,TResult? Function( _ImATeapot value)?  imATeapot,TResult? Function( _UnprocessableEntity value)?  unprocessableEntity,TResult? Function( _Locked value)?  locked,TResult? Function( _FailedDependency value)?  failedDependency,TResult? Function( _UpgradeRequired value)?  upgradeRequired,TResult? Function( _PreconditionRequired value)?  preconditionRequired,TResult? Function( _TooManyRequests value)?  tooManyRequests,TResult? Function( _RequestHeaderFieldsTooLarge value)?  requestHeaderFieldsTooLarge,TResult? Function( _UnavailableForLegalReasons value)?  unavailableForLegalReasons,TResult? Function( _CertificateError value)?  certificateError,TResult? Function( _InternalServerError value)?  internalServerError,TResult? Function( _NotImplemented value)?  notImplemented,TResult? Function( _BadGateway value)?  badGateway,TResult? Function( _ServiceUnavailable value)?  serviceUnavailable,TResult? Function( _GatewayTimeout value)?  gatewayTimeout,TResult? Function( _HttpVersionNotSupported value)?  httpVersionNotSupported,TResult? Function( _InsufficientStorage value)?  insufficientStorage,TResult? Function( _LoopDetected value)?  loopDetected,TResult? Function( _NotExtended value)?  notExtended,TResult? Function( _NetworkAuthenticationRequired value)?  networkAuthenticationRequired,TResult? Function( _SendTimeout value)?  sendTimeout,TResult? Function( _ReceiveTimeout value)?  receiveTimeout,TResult? Function( _RequestCancelled value)?  requestCancelled,TResult? Function( _ConnectionError value)?  connectionError,TResult? Function( _NoInternet value)?  noInternet,TResult? Function( _ParsingError value)?  parsingError,TResult? Function( _Unknown value)?  unknown,}){
final _that = this;
switch (_that) {
case _Ok() when ok != null:
return ok(_that);case _Created() when created != null:
return created(_that);case _Accepted() when accepted != null:
return accepted(_that);case _NoContent() when noContent != null:
return noContent(_that);case _BadRequest() when badRequest != null:
return badRequest(_that);case _UnAuthorized() when unAuthorized != null:
return unAuthorized(_that);case _PaymentRequired() when paymentRequired != null:
return paymentRequired(_that);case _Forbidden() when forbidden != null:
return forbidden(_that);case _NotFound() when notFound != null:
return notFound(_that);case _MethodNotAllowed() when methodNotAllowed != null:
return methodNotAllowed(_that);case _NotAcceptable() when notAcceptable != null:
return notAcceptable(_that);case _ProxyAuthenticationRequired() when proxyAuthenticationRequired != null:
return proxyAuthenticationRequired(_that);case _RequestTimeout() when requestTimeout != null:
return requestTimeout(_that);case _Conflict() when conflict != null:
return conflict(_that);case _Gone() when gone != null:
return gone(_that);case _LengthRequired() when lengthRequired != null:
return lengthRequired(_that);case _PreconditionFailed() when preconditionFailed != null:
return preconditionFailed(_that);case _PayloadTooLarge() when payloadTooLarge != null:
return payloadTooLarge(_that);case _UriTooLong() when uriTooLong != null:
return uriTooLong(_that);case _UnsupportedMediaType() when unsupportedMediaType != null:
return unsupportedMediaType(_that);case _RangeNotSatisfiable() when rangeNotSatisfiable != null:
return rangeNotSatisfiable(_that);case _ExpectationFailed() when expectationFailed != null:
return expectationFailed(_that);case _ImATeapot() when imATeapot != null:
return imATeapot(_that);case _UnprocessableEntity() when unprocessableEntity != null:
return unprocessableEntity(_that);case _Locked() when locked != null:
return locked(_that);case _FailedDependency() when failedDependency != null:
return failedDependency(_that);case _UpgradeRequired() when upgradeRequired != null:
return upgradeRequired(_that);case _PreconditionRequired() when preconditionRequired != null:
return preconditionRequired(_that);case _TooManyRequests() when tooManyRequests != null:
return tooManyRequests(_that);case _RequestHeaderFieldsTooLarge() when requestHeaderFieldsTooLarge != null:
return requestHeaderFieldsTooLarge(_that);case _UnavailableForLegalReasons() when unavailableForLegalReasons != null:
return unavailableForLegalReasons(_that);case _CertificateError() when certificateError != null:
return certificateError(_that);case _InternalServerError() when internalServerError != null:
return internalServerError(_that);case _NotImplemented() when notImplemented != null:
return notImplemented(_that);case _BadGateway() when badGateway != null:
return badGateway(_that);case _ServiceUnavailable() when serviceUnavailable != null:
return serviceUnavailable(_that);case _GatewayTimeout() when gatewayTimeout != null:
return gatewayTimeout(_that);case _HttpVersionNotSupported() when httpVersionNotSupported != null:
return httpVersionNotSupported(_that);case _InsufficientStorage() when insufficientStorage != null:
return insufficientStorage(_that);case _LoopDetected() when loopDetected != null:
return loopDetected(_that);case _NotExtended() when notExtended != null:
return notExtended(_that);case _NetworkAuthenticationRequired() when networkAuthenticationRequired != null:
return networkAuthenticationRequired(_that);case _SendTimeout() when sendTimeout != null:
return sendTimeout(_that);case _ReceiveTimeout() when receiveTimeout != null:
return receiveTimeout(_that);case _RequestCancelled() when requestCancelled != null:
return requestCancelled(_that);case _ConnectionError() when connectionError != null:
return connectionError(_that);case _NoInternet() when noInternet != null:
return noInternet(_that);case _ParsingError() when parsingError != null:
return parsingError(_that);case _Unknown() when unknown != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String message)?  ok,TResult Function( String message)?  created,TResult Function( String message)?  accepted,TResult Function( String message)?  noContent,TResult Function( String message)?  badRequest,TResult Function( String message)?  unAuthorized,TResult Function( String message)?  paymentRequired,TResult Function( String message)?  forbidden,TResult Function( String message)?  notFound,TResult Function( String message)?  methodNotAllowed,TResult Function( String message)?  notAcceptable,TResult Function( String message)?  proxyAuthenticationRequired,TResult Function( String message)?  requestTimeout,TResult Function( String message)?  conflict,TResult Function( String message)?  gone,TResult Function( String message)?  lengthRequired,TResult Function( String message)?  preconditionFailed,TResult Function( String message)?  payloadTooLarge,TResult Function( String message)?  uriTooLong,TResult Function( String message)?  unsupportedMediaType,TResult Function( String message)?  rangeNotSatisfiable,TResult Function( String message)?  expectationFailed,TResult Function( String message)?  imATeapot,TResult Function( String message)?  unprocessableEntity,TResult Function( String message)?  locked,TResult Function( String message)?  failedDependency,TResult Function( String message)?  upgradeRequired,TResult Function( String message)?  preconditionRequired,TResult Function( String message)?  tooManyRequests,TResult Function( String message)?  requestHeaderFieldsTooLarge,TResult Function( String message)?  unavailableForLegalReasons,TResult Function( String message)?  certificateError,TResult Function( String message)?  internalServerError,TResult Function( String message)?  notImplemented,TResult Function( String message)?  badGateway,TResult Function( String message)?  serviceUnavailable,TResult Function( String message)?  gatewayTimeout,TResult Function( String message)?  httpVersionNotSupported,TResult Function( String message)?  insufficientStorage,TResult Function( String message)?  loopDetected,TResult Function( String message)?  notExtended,TResult Function( String message)?  networkAuthenticationRequired,TResult Function( String message)?  sendTimeout,TResult Function( String message)?  receiveTimeout,TResult Function( String message)?  requestCancelled,TResult Function( String message)?  connectionError,TResult Function( String message)?  noInternet,TResult Function( String message)?  parsingError,TResult Function( String message)?  unknown,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ok() when ok != null:
return ok(_that.message);case _Created() when created != null:
return created(_that.message);case _Accepted() when accepted != null:
return accepted(_that.message);case _NoContent() when noContent != null:
return noContent(_that.message);case _BadRequest() when badRequest != null:
return badRequest(_that.message);case _UnAuthorized() when unAuthorized != null:
return unAuthorized(_that.message);case _PaymentRequired() when paymentRequired != null:
return paymentRequired(_that.message);case _Forbidden() when forbidden != null:
return forbidden(_that.message);case _NotFound() when notFound != null:
return notFound(_that.message);case _MethodNotAllowed() when methodNotAllowed != null:
return methodNotAllowed(_that.message);case _NotAcceptable() when notAcceptable != null:
return notAcceptable(_that.message);case _ProxyAuthenticationRequired() when proxyAuthenticationRequired != null:
return proxyAuthenticationRequired(_that.message);case _RequestTimeout() when requestTimeout != null:
return requestTimeout(_that.message);case _Conflict() when conflict != null:
return conflict(_that.message);case _Gone() when gone != null:
return gone(_that.message);case _LengthRequired() when lengthRequired != null:
return lengthRequired(_that.message);case _PreconditionFailed() when preconditionFailed != null:
return preconditionFailed(_that.message);case _PayloadTooLarge() when payloadTooLarge != null:
return payloadTooLarge(_that.message);case _UriTooLong() when uriTooLong != null:
return uriTooLong(_that.message);case _UnsupportedMediaType() when unsupportedMediaType != null:
return unsupportedMediaType(_that.message);case _RangeNotSatisfiable() when rangeNotSatisfiable != null:
return rangeNotSatisfiable(_that.message);case _ExpectationFailed() when expectationFailed != null:
return expectationFailed(_that.message);case _ImATeapot() when imATeapot != null:
return imATeapot(_that.message);case _UnprocessableEntity() when unprocessableEntity != null:
return unprocessableEntity(_that.message);case _Locked() when locked != null:
return locked(_that.message);case _FailedDependency() when failedDependency != null:
return failedDependency(_that.message);case _UpgradeRequired() when upgradeRequired != null:
return upgradeRequired(_that.message);case _PreconditionRequired() when preconditionRequired != null:
return preconditionRequired(_that.message);case _TooManyRequests() when tooManyRequests != null:
return tooManyRequests(_that.message);case _RequestHeaderFieldsTooLarge() when requestHeaderFieldsTooLarge != null:
return requestHeaderFieldsTooLarge(_that.message);case _UnavailableForLegalReasons() when unavailableForLegalReasons != null:
return unavailableForLegalReasons(_that.message);case _CertificateError() when certificateError != null:
return certificateError(_that.message);case _InternalServerError() when internalServerError != null:
return internalServerError(_that.message);case _NotImplemented() when notImplemented != null:
return notImplemented(_that.message);case _BadGateway() when badGateway != null:
return badGateway(_that.message);case _ServiceUnavailable() when serviceUnavailable != null:
return serviceUnavailable(_that.message);case _GatewayTimeout() when gatewayTimeout != null:
return gatewayTimeout(_that.message);case _HttpVersionNotSupported() when httpVersionNotSupported != null:
return httpVersionNotSupported(_that.message);case _InsufficientStorage() when insufficientStorage != null:
return insufficientStorage(_that.message);case _LoopDetected() when loopDetected != null:
return loopDetected(_that.message);case _NotExtended() when notExtended != null:
return notExtended(_that.message);case _NetworkAuthenticationRequired() when networkAuthenticationRequired != null:
return networkAuthenticationRequired(_that.message);case _SendTimeout() when sendTimeout != null:
return sendTimeout(_that.message);case _ReceiveTimeout() when receiveTimeout != null:
return receiveTimeout(_that.message);case _RequestCancelled() when requestCancelled != null:
return requestCancelled(_that.message);case _ConnectionError() when connectionError != null:
return connectionError(_that.message);case _NoInternet() when noInternet != null:
return noInternet(_that.message);case _ParsingError() when parsingError != null:
return parsingError(_that.message);case _Unknown() when unknown != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String message)  ok,required TResult Function( String message)  created,required TResult Function( String message)  accepted,required TResult Function( String message)  noContent,required TResult Function( String message)  badRequest,required TResult Function( String message)  unAuthorized,required TResult Function( String message)  paymentRequired,required TResult Function( String message)  forbidden,required TResult Function( String message)  notFound,required TResult Function( String message)  methodNotAllowed,required TResult Function( String message)  notAcceptable,required TResult Function( String message)  proxyAuthenticationRequired,required TResult Function( String message)  requestTimeout,required TResult Function( String message)  conflict,required TResult Function( String message)  gone,required TResult Function( String message)  lengthRequired,required TResult Function( String message)  preconditionFailed,required TResult Function( String message)  payloadTooLarge,required TResult Function( String message)  uriTooLong,required TResult Function( String message)  unsupportedMediaType,required TResult Function( String message)  rangeNotSatisfiable,required TResult Function( String message)  expectationFailed,required TResult Function( String message)  imATeapot,required TResult Function( String message)  unprocessableEntity,required TResult Function( String message)  locked,required TResult Function( String message)  failedDependency,required TResult Function( String message)  upgradeRequired,required TResult Function( String message)  preconditionRequired,required TResult Function( String message)  tooManyRequests,required TResult Function( String message)  requestHeaderFieldsTooLarge,required TResult Function( String message)  unavailableForLegalReasons,required TResult Function( String message)  certificateError,required TResult Function( String message)  internalServerError,required TResult Function( String message)  notImplemented,required TResult Function( String message)  badGateway,required TResult Function( String message)  serviceUnavailable,required TResult Function( String message)  gatewayTimeout,required TResult Function( String message)  httpVersionNotSupported,required TResult Function( String message)  insufficientStorage,required TResult Function( String message)  loopDetected,required TResult Function( String message)  notExtended,required TResult Function( String message)  networkAuthenticationRequired,required TResult Function( String message)  sendTimeout,required TResult Function( String message)  receiveTimeout,required TResult Function( String message)  requestCancelled,required TResult Function( String message)  connectionError,required TResult Function( String message)  noInternet,required TResult Function( String message)  parsingError,required TResult Function( String message)  unknown,}) {final _that = this;
switch (_that) {
case _Ok():
return ok(_that.message);case _Created():
return created(_that.message);case _Accepted():
return accepted(_that.message);case _NoContent():
return noContent(_that.message);case _BadRequest():
return badRequest(_that.message);case _UnAuthorized():
return unAuthorized(_that.message);case _PaymentRequired():
return paymentRequired(_that.message);case _Forbidden():
return forbidden(_that.message);case _NotFound():
return notFound(_that.message);case _MethodNotAllowed():
return methodNotAllowed(_that.message);case _NotAcceptable():
return notAcceptable(_that.message);case _ProxyAuthenticationRequired():
return proxyAuthenticationRequired(_that.message);case _RequestTimeout():
return requestTimeout(_that.message);case _Conflict():
return conflict(_that.message);case _Gone():
return gone(_that.message);case _LengthRequired():
return lengthRequired(_that.message);case _PreconditionFailed():
return preconditionFailed(_that.message);case _PayloadTooLarge():
return payloadTooLarge(_that.message);case _UriTooLong():
return uriTooLong(_that.message);case _UnsupportedMediaType():
return unsupportedMediaType(_that.message);case _RangeNotSatisfiable():
return rangeNotSatisfiable(_that.message);case _ExpectationFailed():
return expectationFailed(_that.message);case _ImATeapot():
return imATeapot(_that.message);case _UnprocessableEntity():
return unprocessableEntity(_that.message);case _Locked():
return locked(_that.message);case _FailedDependency():
return failedDependency(_that.message);case _UpgradeRequired():
return upgradeRequired(_that.message);case _PreconditionRequired():
return preconditionRequired(_that.message);case _TooManyRequests():
return tooManyRequests(_that.message);case _RequestHeaderFieldsTooLarge():
return requestHeaderFieldsTooLarge(_that.message);case _UnavailableForLegalReasons():
return unavailableForLegalReasons(_that.message);case _CertificateError():
return certificateError(_that.message);case _InternalServerError():
return internalServerError(_that.message);case _NotImplemented():
return notImplemented(_that.message);case _BadGateway():
return badGateway(_that.message);case _ServiceUnavailable():
return serviceUnavailable(_that.message);case _GatewayTimeout():
return gatewayTimeout(_that.message);case _HttpVersionNotSupported():
return httpVersionNotSupported(_that.message);case _InsufficientStorage():
return insufficientStorage(_that.message);case _LoopDetected():
return loopDetected(_that.message);case _NotExtended():
return notExtended(_that.message);case _NetworkAuthenticationRequired():
return networkAuthenticationRequired(_that.message);case _SendTimeout():
return sendTimeout(_that.message);case _ReceiveTimeout():
return receiveTimeout(_that.message);case _RequestCancelled():
return requestCancelled(_that.message);case _ConnectionError():
return connectionError(_that.message);case _NoInternet():
return noInternet(_that.message);case _ParsingError():
return parsingError(_that.message);case _Unknown():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String message)?  ok,TResult? Function( String message)?  created,TResult? Function( String message)?  accepted,TResult? Function( String message)?  noContent,TResult? Function( String message)?  badRequest,TResult? Function( String message)?  unAuthorized,TResult? Function( String message)?  paymentRequired,TResult? Function( String message)?  forbidden,TResult? Function( String message)?  notFound,TResult? Function( String message)?  methodNotAllowed,TResult? Function( String message)?  notAcceptable,TResult? Function( String message)?  proxyAuthenticationRequired,TResult? Function( String message)?  requestTimeout,TResult? Function( String message)?  conflict,TResult? Function( String message)?  gone,TResult? Function( String message)?  lengthRequired,TResult? Function( String message)?  preconditionFailed,TResult? Function( String message)?  payloadTooLarge,TResult? Function( String message)?  uriTooLong,TResult? Function( String message)?  unsupportedMediaType,TResult? Function( String message)?  rangeNotSatisfiable,TResult? Function( String message)?  expectationFailed,TResult? Function( String message)?  imATeapot,TResult? Function( String message)?  unprocessableEntity,TResult? Function( String message)?  locked,TResult? Function( String message)?  failedDependency,TResult? Function( String message)?  upgradeRequired,TResult? Function( String message)?  preconditionRequired,TResult? Function( String message)?  tooManyRequests,TResult? Function( String message)?  requestHeaderFieldsTooLarge,TResult? Function( String message)?  unavailableForLegalReasons,TResult? Function( String message)?  certificateError,TResult? Function( String message)?  internalServerError,TResult? Function( String message)?  notImplemented,TResult? Function( String message)?  badGateway,TResult? Function( String message)?  serviceUnavailable,TResult? Function( String message)?  gatewayTimeout,TResult? Function( String message)?  httpVersionNotSupported,TResult? Function( String message)?  insufficientStorage,TResult? Function( String message)?  loopDetected,TResult? Function( String message)?  notExtended,TResult? Function( String message)?  networkAuthenticationRequired,TResult? Function( String message)?  sendTimeout,TResult? Function( String message)?  receiveTimeout,TResult? Function( String message)?  requestCancelled,TResult? Function( String message)?  connectionError,TResult? Function( String message)?  noInternet,TResult? Function( String message)?  parsingError,TResult? Function( String message)?  unknown,}) {final _that = this;
switch (_that) {
case _Ok() when ok != null:
return ok(_that.message);case _Created() when created != null:
return created(_that.message);case _Accepted() when accepted != null:
return accepted(_that.message);case _NoContent() when noContent != null:
return noContent(_that.message);case _BadRequest() when badRequest != null:
return badRequest(_that.message);case _UnAuthorized() when unAuthorized != null:
return unAuthorized(_that.message);case _PaymentRequired() when paymentRequired != null:
return paymentRequired(_that.message);case _Forbidden() when forbidden != null:
return forbidden(_that.message);case _NotFound() when notFound != null:
return notFound(_that.message);case _MethodNotAllowed() when methodNotAllowed != null:
return methodNotAllowed(_that.message);case _NotAcceptable() when notAcceptable != null:
return notAcceptable(_that.message);case _ProxyAuthenticationRequired() when proxyAuthenticationRequired != null:
return proxyAuthenticationRequired(_that.message);case _RequestTimeout() when requestTimeout != null:
return requestTimeout(_that.message);case _Conflict() when conflict != null:
return conflict(_that.message);case _Gone() when gone != null:
return gone(_that.message);case _LengthRequired() when lengthRequired != null:
return lengthRequired(_that.message);case _PreconditionFailed() when preconditionFailed != null:
return preconditionFailed(_that.message);case _PayloadTooLarge() when payloadTooLarge != null:
return payloadTooLarge(_that.message);case _UriTooLong() when uriTooLong != null:
return uriTooLong(_that.message);case _UnsupportedMediaType() when unsupportedMediaType != null:
return unsupportedMediaType(_that.message);case _RangeNotSatisfiable() when rangeNotSatisfiable != null:
return rangeNotSatisfiable(_that.message);case _ExpectationFailed() when expectationFailed != null:
return expectationFailed(_that.message);case _ImATeapot() when imATeapot != null:
return imATeapot(_that.message);case _UnprocessableEntity() when unprocessableEntity != null:
return unprocessableEntity(_that.message);case _Locked() when locked != null:
return locked(_that.message);case _FailedDependency() when failedDependency != null:
return failedDependency(_that.message);case _UpgradeRequired() when upgradeRequired != null:
return upgradeRequired(_that.message);case _PreconditionRequired() when preconditionRequired != null:
return preconditionRequired(_that.message);case _TooManyRequests() when tooManyRequests != null:
return tooManyRequests(_that.message);case _RequestHeaderFieldsTooLarge() when requestHeaderFieldsTooLarge != null:
return requestHeaderFieldsTooLarge(_that.message);case _UnavailableForLegalReasons() when unavailableForLegalReasons != null:
return unavailableForLegalReasons(_that.message);case _CertificateError() when certificateError != null:
return certificateError(_that.message);case _InternalServerError() when internalServerError != null:
return internalServerError(_that.message);case _NotImplemented() when notImplemented != null:
return notImplemented(_that.message);case _BadGateway() when badGateway != null:
return badGateway(_that.message);case _ServiceUnavailable() when serviceUnavailable != null:
return serviceUnavailable(_that.message);case _GatewayTimeout() when gatewayTimeout != null:
return gatewayTimeout(_that.message);case _HttpVersionNotSupported() when httpVersionNotSupported != null:
return httpVersionNotSupported(_that.message);case _InsufficientStorage() when insufficientStorage != null:
return insufficientStorage(_that.message);case _LoopDetected() when loopDetected != null:
return loopDetected(_that.message);case _NotExtended() when notExtended != null:
return notExtended(_that.message);case _NetworkAuthenticationRequired() when networkAuthenticationRequired != null:
return networkAuthenticationRequired(_that.message);case _SendTimeout() when sendTimeout != null:
return sendTimeout(_that.message);case _ReceiveTimeout() when receiveTimeout != null:
return receiveTimeout(_that.message);case _RequestCancelled() when requestCancelled != null:
return requestCancelled(_that.message);case _ConnectionError() when connectionError != null:
return connectionError(_that.message);case _NoInternet() when noInternet != null:
return noInternet(_that.message);case _ParsingError() when parsingError != null:
return parsingError(_that.message);case _Unknown() when unknown != null:
return unknown(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class _Ok extends HttpFailure {
  const _Ok(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OkCopyWith<_Ok> get copyWith => __$OkCopyWithImpl<_Ok>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ok&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$OkCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$OkCopyWith(_Ok value, $Res Function(_Ok) _then) = __$OkCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$OkCopyWithImpl<$Res>
    implements _$OkCopyWith<$Res> {
  __$OkCopyWithImpl(this._self, this._then);

  final _Ok _self;
  final $Res Function(_Ok) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Ok(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Created extends HttpFailure {
  const _Created(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatedCopyWith<_Created> get copyWith => __$CreatedCopyWithImpl<_Created>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Created&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$CreatedCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$CreatedCopyWith(_Created value, $Res Function(_Created) _then) = __$CreatedCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CreatedCopyWithImpl<$Res>
    implements _$CreatedCopyWith<$Res> {
  __$CreatedCopyWithImpl(this._self, this._then);

  final _Created _self;
  final $Res Function(_Created) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Created(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Accepted extends HttpFailure {
  const _Accepted(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AcceptedCopyWith<_Accepted> get copyWith => __$AcceptedCopyWithImpl<_Accepted>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Accepted&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$AcceptedCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$AcceptedCopyWith(_Accepted value, $Res Function(_Accepted) _then) = __$AcceptedCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$AcceptedCopyWithImpl<$Res>
    implements _$AcceptedCopyWith<$Res> {
  __$AcceptedCopyWithImpl(this._self, this._then);

  final _Accepted _self;
  final $Res Function(_Accepted) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Accepted(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _NoContent extends HttpFailure {
  const _NoContent(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoContentCopyWith<_NoContent> get copyWith => __$NoContentCopyWithImpl<_NoContent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoContent&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$NoContentCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$NoContentCopyWith(_NoContent value, $Res Function(_NoContent) _then) = __$NoContentCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$NoContentCopyWithImpl<$Res>
    implements _$NoContentCopyWith<$Res> {
  __$NoContentCopyWithImpl(this._self, this._then);

  final _NoContent _self;
  final $Res Function(_NoContent) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_NoContent(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _BadRequest extends HttpFailure {
  const _BadRequest(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BadRequestCopyWith<_BadRequest> get copyWith => __$BadRequestCopyWithImpl<_BadRequest>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BadRequest&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$BadRequestCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$BadRequestCopyWith(_BadRequest value, $Res Function(_BadRequest) _then) = __$BadRequestCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$BadRequestCopyWithImpl<$Res>
    implements _$BadRequestCopyWith<$Res> {
  __$BadRequestCopyWithImpl(this._self, this._then);

  final _BadRequest _self;
  final $Res Function(_BadRequest) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_BadRequest(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UnAuthorized extends HttpFailure {
  const _UnAuthorized(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnAuthorizedCopyWith<_UnAuthorized> get copyWith => __$UnAuthorizedCopyWithImpl<_UnAuthorized>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnAuthorized&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$UnAuthorizedCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$UnAuthorizedCopyWith(_UnAuthorized value, $Res Function(_UnAuthorized) _then) = __$UnAuthorizedCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UnAuthorizedCopyWithImpl<$Res>
    implements _$UnAuthorizedCopyWith<$Res> {
  __$UnAuthorizedCopyWithImpl(this._self, this._then);

  final _UnAuthorized _self;
  final $Res Function(_UnAuthorized) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UnAuthorized(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PaymentRequired extends HttpFailure {
  const _PaymentRequired(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PaymentRequiredCopyWith<_PaymentRequired> get copyWith => __$PaymentRequiredCopyWithImpl<_PaymentRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PaymentRequired&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$PaymentRequiredCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$PaymentRequiredCopyWith(_PaymentRequired value, $Res Function(_PaymentRequired) _then) = __$PaymentRequiredCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$PaymentRequiredCopyWithImpl<$Res>
    implements _$PaymentRequiredCopyWith<$Res> {
  __$PaymentRequiredCopyWithImpl(this._self, this._then);

  final _PaymentRequired _self;
  final $Res Function(_PaymentRequired) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_PaymentRequired(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Forbidden extends HttpFailure {
  const _Forbidden(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ForbiddenCopyWith<_Forbidden> get copyWith => __$ForbiddenCopyWithImpl<_Forbidden>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Forbidden&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$ForbiddenCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$ForbiddenCopyWith(_Forbidden value, $Res Function(_Forbidden) _then) = __$ForbiddenCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ForbiddenCopyWithImpl<$Res>
    implements _$ForbiddenCopyWith<$Res> {
  __$ForbiddenCopyWithImpl(this._self, this._then);

  final _Forbidden _self;
  final $Res Function(_Forbidden) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Forbidden(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _NotFound extends HttpFailure {
  const _NotFound(final  String message): super._(message);
  



/// Create a copy of HttpFailure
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
abstract mixin class _$NotFoundCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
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

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_NotFound(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _MethodNotAllowed extends HttpFailure {
  const _MethodNotAllowed(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MethodNotAllowedCopyWith<_MethodNotAllowed> get copyWith => __$MethodNotAllowedCopyWithImpl<_MethodNotAllowed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MethodNotAllowed&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$MethodNotAllowedCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$MethodNotAllowedCopyWith(_MethodNotAllowed value, $Res Function(_MethodNotAllowed) _then) = __$MethodNotAllowedCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$MethodNotAllowedCopyWithImpl<$Res>
    implements _$MethodNotAllowedCopyWith<$Res> {
  __$MethodNotAllowedCopyWithImpl(this._self, this._then);

  final _MethodNotAllowed _self;
  final $Res Function(_MethodNotAllowed) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_MethodNotAllowed(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _NotAcceptable extends HttpFailure {
  const _NotAcceptable(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotAcceptableCopyWith<_NotAcceptable> get copyWith => __$NotAcceptableCopyWithImpl<_NotAcceptable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotAcceptable&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$NotAcceptableCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$NotAcceptableCopyWith(_NotAcceptable value, $Res Function(_NotAcceptable) _then) = __$NotAcceptableCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$NotAcceptableCopyWithImpl<$Res>
    implements _$NotAcceptableCopyWith<$Res> {
  __$NotAcceptableCopyWithImpl(this._self, this._then);

  final _NotAcceptable _self;
  final $Res Function(_NotAcceptable) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_NotAcceptable(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ProxyAuthenticationRequired extends HttpFailure {
  const _ProxyAuthenticationRequired(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProxyAuthenticationRequiredCopyWith<_ProxyAuthenticationRequired> get copyWith => __$ProxyAuthenticationRequiredCopyWithImpl<_ProxyAuthenticationRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProxyAuthenticationRequired&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$ProxyAuthenticationRequiredCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$ProxyAuthenticationRequiredCopyWith(_ProxyAuthenticationRequired value, $Res Function(_ProxyAuthenticationRequired) _then) = __$ProxyAuthenticationRequiredCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ProxyAuthenticationRequiredCopyWithImpl<$Res>
    implements _$ProxyAuthenticationRequiredCopyWith<$Res> {
  __$ProxyAuthenticationRequiredCopyWithImpl(this._self, this._then);

  final _ProxyAuthenticationRequired _self;
  final $Res Function(_ProxyAuthenticationRequired) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ProxyAuthenticationRequired(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RequestTimeout extends HttpFailure {
  const _RequestTimeout(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestTimeoutCopyWith<_RequestTimeout> get copyWith => __$RequestTimeoutCopyWithImpl<_RequestTimeout>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestTimeout&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$RequestTimeoutCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$RequestTimeoutCopyWith(_RequestTimeout value, $Res Function(_RequestTimeout) _then) = __$RequestTimeoutCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$RequestTimeoutCopyWithImpl<$Res>
    implements _$RequestTimeoutCopyWith<$Res> {
  __$RequestTimeoutCopyWithImpl(this._self, this._then);

  final _RequestTimeout _self;
  final $Res Function(_RequestTimeout) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_RequestTimeout(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Conflict extends HttpFailure {
  const _Conflict(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConflictCopyWith<_Conflict> get copyWith => __$ConflictCopyWithImpl<_Conflict>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Conflict&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$ConflictCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$ConflictCopyWith(_Conflict value, $Res Function(_Conflict) _then) = __$ConflictCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ConflictCopyWithImpl<$Res>
    implements _$ConflictCopyWith<$Res> {
  __$ConflictCopyWithImpl(this._self, this._then);

  final _Conflict _self;
  final $Res Function(_Conflict) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Conflict(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Gone extends HttpFailure {
  const _Gone(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoneCopyWith<_Gone> get copyWith => __$GoneCopyWithImpl<_Gone>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Gone&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$GoneCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$GoneCopyWith(_Gone value, $Res Function(_Gone) _then) = __$GoneCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$GoneCopyWithImpl<$Res>
    implements _$GoneCopyWith<$Res> {
  __$GoneCopyWithImpl(this._self, this._then);

  final _Gone _self;
  final $Res Function(_Gone) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Gone(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _LengthRequired extends HttpFailure {
  const _LengthRequired(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LengthRequiredCopyWith<_LengthRequired> get copyWith => __$LengthRequiredCopyWithImpl<_LengthRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LengthRequired&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$LengthRequiredCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$LengthRequiredCopyWith(_LengthRequired value, $Res Function(_LengthRequired) _then) = __$LengthRequiredCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$LengthRequiredCopyWithImpl<$Res>
    implements _$LengthRequiredCopyWith<$Res> {
  __$LengthRequiredCopyWithImpl(this._self, this._then);

  final _LengthRequired _self;
  final $Res Function(_LengthRequired) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_LengthRequired(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PreconditionFailed extends HttpFailure {
  const _PreconditionFailed(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreconditionFailedCopyWith<_PreconditionFailed> get copyWith => __$PreconditionFailedCopyWithImpl<_PreconditionFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreconditionFailed&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$PreconditionFailedCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$PreconditionFailedCopyWith(_PreconditionFailed value, $Res Function(_PreconditionFailed) _then) = __$PreconditionFailedCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$PreconditionFailedCopyWithImpl<$Res>
    implements _$PreconditionFailedCopyWith<$Res> {
  __$PreconditionFailedCopyWithImpl(this._self, this._then);

  final _PreconditionFailed _self;
  final $Res Function(_PreconditionFailed) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_PreconditionFailed(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PayloadTooLarge extends HttpFailure {
  const _PayloadTooLarge(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PayloadTooLargeCopyWith<_PayloadTooLarge> get copyWith => __$PayloadTooLargeCopyWithImpl<_PayloadTooLarge>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PayloadTooLarge&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$PayloadTooLargeCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$PayloadTooLargeCopyWith(_PayloadTooLarge value, $Res Function(_PayloadTooLarge) _then) = __$PayloadTooLargeCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$PayloadTooLargeCopyWithImpl<$Res>
    implements _$PayloadTooLargeCopyWith<$Res> {
  __$PayloadTooLargeCopyWithImpl(this._self, this._then);

  final _PayloadTooLarge _self;
  final $Res Function(_PayloadTooLarge) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_PayloadTooLarge(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UriTooLong extends HttpFailure {
  const _UriTooLong(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UriTooLongCopyWith<_UriTooLong> get copyWith => __$UriTooLongCopyWithImpl<_UriTooLong>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UriTooLong&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$UriTooLongCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$UriTooLongCopyWith(_UriTooLong value, $Res Function(_UriTooLong) _then) = __$UriTooLongCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UriTooLongCopyWithImpl<$Res>
    implements _$UriTooLongCopyWith<$Res> {
  __$UriTooLongCopyWithImpl(this._self, this._then);

  final _UriTooLong _self;
  final $Res Function(_UriTooLong) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UriTooLong(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UnsupportedMediaType extends HttpFailure {
  const _UnsupportedMediaType(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnsupportedMediaTypeCopyWith<_UnsupportedMediaType> get copyWith => __$UnsupportedMediaTypeCopyWithImpl<_UnsupportedMediaType>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnsupportedMediaType&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$UnsupportedMediaTypeCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$UnsupportedMediaTypeCopyWith(_UnsupportedMediaType value, $Res Function(_UnsupportedMediaType) _then) = __$UnsupportedMediaTypeCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UnsupportedMediaTypeCopyWithImpl<$Res>
    implements _$UnsupportedMediaTypeCopyWith<$Res> {
  __$UnsupportedMediaTypeCopyWithImpl(this._self, this._then);

  final _UnsupportedMediaType _self;
  final $Res Function(_UnsupportedMediaType) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UnsupportedMediaType(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RangeNotSatisfiable extends HttpFailure {
  const _RangeNotSatisfiable(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RangeNotSatisfiableCopyWith<_RangeNotSatisfiable> get copyWith => __$RangeNotSatisfiableCopyWithImpl<_RangeNotSatisfiable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RangeNotSatisfiable&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$RangeNotSatisfiableCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$RangeNotSatisfiableCopyWith(_RangeNotSatisfiable value, $Res Function(_RangeNotSatisfiable) _then) = __$RangeNotSatisfiableCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$RangeNotSatisfiableCopyWithImpl<$Res>
    implements _$RangeNotSatisfiableCopyWith<$Res> {
  __$RangeNotSatisfiableCopyWithImpl(this._self, this._then);

  final _RangeNotSatisfiable _self;
  final $Res Function(_RangeNotSatisfiable) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_RangeNotSatisfiable(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ExpectationFailed extends HttpFailure {
  const _ExpectationFailed(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExpectationFailedCopyWith<_ExpectationFailed> get copyWith => __$ExpectationFailedCopyWithImpl<_ExpectationFailed>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExpectationFailed&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$ExpectationFailedCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$ExpectationFailedCopyWith(_ExpectationFailed value, $Res Function(_ExpectationFailed) _then) = __$ExpectationFailedCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ExpectationFailedCopyWithImpl<$Res>
    implements _$ExpectationFailedCopyWith<$Res> {
  __$ExpectationFailedCopyWithImpl(this._self, this._then);

  final _ExpectationFailed _self;
  final $Res Function(_ExpectationFailed) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ExpectationFailed(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ImATeapot extends HttpFailure {
  const _ImATeapot(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImATeapotCopyWith<_ImATeapot> get copyWith => __$ImATeapotCopyWithImpl<_ImATeapot>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImATeapot&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$ImATeapotCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$ImATeapotCopyWith(_ImATeapot value, $Res Function(_ImATeapot) _then) = __$ImATeapotCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ImATeapotCopyWithImpl<$Res>
    implements _$ImATeapotCopyWith<$Res> {
  __$ImATeapotCopyWithImpl(this._self, this._then);

  final _ImATeapot _self;
  final $Res Function(_ImATeapot) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ImATeapot(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UnprocessableEntity extends HttpFailure {
  const _UnprocessableEntity(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnprocessableEntityCopyWith<_UnprocessableEntity> get copyWith => __$UnprocessableEntityCopyWithImpl<_UnprocessableEntity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnprocessableEntity&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$UnprocessableEntityCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$UnprocessableEntityCopyWith(_UnprocessableEntity value, $Res Function(_UnprocessableEntity) _then) = __$UnprocessableEntityCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UnprocessableEntityCopyWithImpl<$Res>
    implements _$UnprocessableEntityCopyWith<$Res> {
  __$UnprocessableEntityCopyWithImpl(this._self, this._then);

  final _UnprocessableEntity _self;
  final $Res Function(_UnprocessableEntity) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UnprocessableEntity(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Locked extends HttpFailure {
  const _Locked(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LockedCopyWith<_Locked> get copyWith => __$LockedCopyWithImpl<_Locked>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Locked&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$LockedCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$LockedCopyWith(_Locked value, $Res Function(_Locked) _then) = __$LockedCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$LockedCopyWithImpl<$Res>
    implements _$LockedCopyWith<$Res> {
  __$LockedCopyWithImpl(this._self, this._then);

  final _Locked _self;
  final $Res Function(_Locked) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Locked(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _FailedDependency extends HttpFailure {
  const _FailedDependency(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FailedDependencyCopyWith<_FailedDependency> get copyWith => __$FailedDependencyCopyWithImpl<_FailedDependency>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FailedDependency&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$FailedDependencyCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$FailedDependencyCopyWith(_FailedDependency value, $Res Function(_FailedDependency) _then) = __$FailedDependencyCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$FailedDependencyCopyWithImpl<$Res>
    implements _$FailedDependencyCopyWith<$Res> {
  __$FailedDependencyCopyWithImpl(this._self, this._then);

  final _FailedDependency _self;
  final $Res Function(_FailedDependency) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_FailedDependency(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpgradeRequired extends HttpFailure {
  const _UpgradeRequired(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpgradeRequiredCopyWith<_UpgradeRequired> get copyWith => __$UpgradeRequiredCopyWithImpl<_UpgradeRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpgradeRequired&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$UpgradeRequiredCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$UpgradeRequiredCopyWith(_UpgradeRequired value, $Res Function(_UpgradeRequired) _then) = __$UpgradeRequiredCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UpgradeRequiredCopyWithImpl<$Res>
    implements _$UpgradeRequiredCopyWith<$Res> {
  __$UpgradeRequiredCopyWithImpl(this._self, this._then);

  final _UpgradeRequired _self;
  final $Res Function(_UpgradeRequired) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UpgradeRequired(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PreconditionRequired extends HttpFailure {
  const _PreconditionRequired(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PreconditionRequiredCopyWith<_PreconditionRequired> get copyWith => __$PreconditionRequiredCopyWithImpl<_PreconditionRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PreconditionRequired&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$PreconditionRequiredCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$PreconditionRequiredCopyWith(_PreconditionRequired value, $Res Function(_PreconditionRequired) _then) = __$PreconditionRequiredCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$PreconditionRequiredCopyWithImpl<$Res>
    implements _$PreconditionRequiredCopyWith<$Res> {
  __$PreconditionRequiredCopyWithImpl(this._self, this._then);

  final _PreconditionRequired _self;
  final $Res Function(_PreconditionRequired) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_PreconditionRequired(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _TooManyRequests extends HttpFailure {
  const _TooManyRequests(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TooManyRequestsCopyWith<_TooManyRequests> get copyWith => __$TooManyRequestsCopyWithImpl<_TooManyRequests>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TooManyRequests&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$TooManyRequestsCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$TooManyRequestsCopyWith(_TooManyRequests value, $Res Function(_TooManyRequests) _then) = __$TooManyRequestsCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$TooManyRequestsCopyWithImpl<$Res>
    implements _$TooManyRequestsCopyWith<$Res> {
  __$TooManyRequestsCopyWithImpl(this._self, this._then);

  final _TooManyRequests _self;
  final $Res Function(_TooManyRequests) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_TooManyRequests(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RequestHeaderFieldsTooLarge extends HttpFailure {
  const _RequestHeaderFieldsTooLarge(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestHeaderFieldsTooLargeCopyWith<_RequestHeaderFieldsTooLarge> get copyWith => __$RequestHeaderFieldsTooLargeCopyWithImpl<_RequestHeaderFieldsTooLarge>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestHeaderFieldsTooLarge&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$RequestHeaderFieldsTooLargeCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$RequestHeaderFieldsTooLargeCopyWith(_RequestHeaderFieldsTooLarge value, $Res Function(_RequestHeaderFieldsTooLarge) _then) = __$RequestHeaderFieldsTooLargeCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$RequestHeaderFieldsTooLargeCopyWithImpl<$Res>
    implements _$RequestHeaderFieldsTooLargeCopyWith<$Res> {
  __$RequestHeaderFieldsTooLargeCopyWithImpl(this._self, this._then);

  final _RequestHeaderFieldsTooLarge _self;
  final $Res Function(_RequestHeaderFieldsTooLarge) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_RequestHeaderFieldsTooLarge(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UnavailableForLegalReasons extends HttpFailure {
  const _UnavailableForLegalReasons(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UnavailableForLegalReasonsCopyWith<_UnavailableForLegalReasons> get copyWith => __$UnavailableForLegalReasonsCopyWithImpl<_UnavailableForLegalReasons>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UnavailableForLegalReasons&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$UnavailableForLegalReasonsCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$UnavailableForLegalReasonsCopyWith(_UnavailableForLegalReasons value, $Res Function(_UnavailableForLegalReasons) _then) = __$UnavailableForLegalReasonsCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$UnavailableForLegalReasonsCopyWithImpl<$Res>
    implements _$UnavailableForLegalReasonsCopyWith<$Res> {
  __$UnavailableForLegalReasonsCopyWithImpl(this._self, this._then);

  final _UnavailableForLegalReasons _self;
  final $Res Function(_UnavailableForLegalReasons) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_UnavailableForLegalReasons(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CertificateError extends HttpFailure {
  const _CertificateError(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CertificateErrorCopyWith<_CertificateError> get copyWith => __$CertificateErrorCopyWithImpl<_CertificateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CertificateError&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$CertificateErrorCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$CertificateErrorCopyWith(_CertificateError value, $Res Function(_CertificateError) _then) = __$CertificateErrorCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$CertificateErrorCopyWithImpl<$Res>
    implements _$CertificateErrorCopyWith<$Res> {
  __$CertificateErrorCopyWithImpl(this._self, this._then);

  final _CertificateError _self;
  final $Res Function(_CertificateError) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_CertificateError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _InternalServerError extends HttpFailure {
  const _InternalServerError(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InternalServerErrorCopyWith<_InternalServerError> get copyWith => __$InternalServerErrorCopyWithImpl<_InternalServerError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InternalServerError&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$InternalServerErrorCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$InternalServerErrorCopyWith(_InternalServerError value, $Res Function(_InternalServerError) _then) = __$InternalServerErrorCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$InternalServerErrorCopyWithImpl<$Res>
    implements _$InternalServerErrorCopyWith<$Res> {
  __$InternalServerErrorCopyWithImpl(this._self, this._then);

  final _InternalServerError _self;
  final $Res Function(_InternalServerError) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_InternalServerError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _NotImplemented extends HttpFailure {
  const _NotImplemented(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotImplementedCopyWith<_NotImplemented> get copyWith => __$NotImplementedCopyWithImpl<_NotImplemented>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotImplemented&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$NotImplementedCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$NotImplementedCopyWith(_NotImplemented value, $Res Function(_NotImplemented) _then) = __$NotImplementedCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$NotImplementedCopyWithImpl<$Res>
    implements _$NotImplementedCopyWith<$Res> {
  __$NotImplementedCopyWithImpl(this._self, this._then);

  final _NotImplemented _self;
  final $Res Function(_NotImplemented) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_NotImplemented(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _BadGateway extends HttpFailure {
  const _BadGateway(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BadGatewayCopyWith<_BadGateway> get copyWith => __$BadGatewayCopyWithImpl<_BadGateway>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BadGateway&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$BadGatewayCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$BadGatewayCopyWith(_BadGateway value, $Res Function(_BadGateway) _then) = __$BadGatewayCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$BadGatewayCopyWithImpl<$Res>
    implements _$BadGatewayCopyWith<$Res> {
  __$BadGatewayCopyWithImpl(this._self, this._then);

  final _BadGateway _self;
  final $Res Function(_BadGateway) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_BadGateway(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ServiceUnavailable extends HttpFailure {
  const _ServiceUnavailable(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServiceUnavailableCopyWith<_ServiceUnavailable> get copyWith => __$ServiceUnavailableCopyWithImpl<_ServiceUnavailable>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServiceUnavailable&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$ServiceUnavailableCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$ServiceUnavailableCopyWith(_ServiceUnavailable value, $Res Function(_ServiceUnavailable) _then) = __$ServiceUnavailableCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ServiceUnavailableCopyWithImpl<$Res>
    implements _$ServiceUnavailableCopyWith<$Res> {
  __$ServiceUnavailableCopyWithImpl(this._self, this._then);

  final _ServiceUnavailable _self;
  final $Res Function(_ServiceUnavailable) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ServiceUnavailable(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _GatewayTimeout extends HttpFailure {
  const _GatewayTimeout(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GatewayTimeoutCopyWith<_GatewayTimeout> get copyWith => __$GatewayTimeoutCopyWithImpl<_GatewayTimeout>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GatewayTimeout&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$GatewayTimeoutCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$GatewayTimeoutCopyWith(_GatewayTimeout value, $Res Function(_GatewayTimeout) _then) = __$GatewayTimeoutCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$GatewayTimeoutCopyWithImpl<$Res>
    implements _$GatewayTimeoutCopyWith<$Res> {
  __$GatewayTimeoutCopyWithImpl(this._self, this._then);

  final _GatewayTimeout _self;
  final $Res Function(_GatewayTimeout) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_GatewayTimeout(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _HttpVersionNotSupported extends HttpFailure {
  const _HttpVersionNotSupported(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HttpVersionNotSupportedCopyWith<_HttpVersionNotSupported> get copyWith => __$HttpVersionNotSupportedCopyWithImpl<_HttpVersionNotSupported>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _HttpVersionNotSupported&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$HttpVersionNotSupportedCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$HttpVersionNotSupportedCopyWith(_HttpVersionNotSupported value, $Res Function(_HttpVersionNotSupported) _then) = __$HttpVersionNotSupportedCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$HttpVersionNotSupportedCopyWithImpl<$Res>
    implements _$HttpVersionNotSupportedCopyWith<$Res> {
  __$HttpVersionNotSupportedCopyWithImpl(this._self, this._then);

  final _HttpVersionNotSupported _self;
  final $Res Function(_HttpVersionNotSupported) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_HttpVersionNotSupported(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _InsufficientStorage extends HttpFailure {
  const _InsufficientStorage(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InsufficientStorageCopyWith<_InsufficientStorage> get copyWith => __$InsufficientStorageCopyWithImpl<_InsufficientStorage>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _InsufficientStorage&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$InsufficientStorageCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$InsufficientStorageCopyWith(_InsufficientStorage value, $Res Function(_InsufficientStorage) _then) = __$InsufficientStorageCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$InsufficientStorageCopyWithImpl<$Res>
    implements _$InsufficientStorageCopyWith<$Res> {
  __$InsufficientStorageCopyWithImpl(this._self, this._then);

  final _InsufficientStorage _self;
  final $Res Function(_InsufficientStorage) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_InsufficientStorage(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _LoopDetected extends HttpFailure {
  const _LoopDetected(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoopDetectedCopyWith<_LoopDetected> get copyWith => __$LoopDetectedCopyWithImpl<_LoopDetected>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoopDetected&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$LoopDetectedCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$LoopDetectedCopyWith(_LoopDetected value, $Res Function(_LoopDetected) _then) = __$LoopDetectedCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$LoopDetectedCopyWithImpl<$Res>
    implements _$LoopDetectedCopyWith<$Res> {
  __$LoopDetectedCopyWithImpl(this._self, this._then);

  final _LoopDetected _self;
  final $Res Function(_LoopDetected) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_LoopDetected(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _NotExtended extends HttpFailure {
  const _NotExtended(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotExtendedCopyWith<_NotExtended> get copyWith => __$NotExtendedCopyWithImpl<_NotExtended>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotExtended&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$NotExtendedCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$NotExtendedCopyWith(_NotExtended value, $Res Function(_NotExtended) _then) = __$NotExtendedCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$NotExtendedCopyWithImpl<$Res>
    implements _$NotExtendedCopyWith<$Res> {
  __$NotExtendedCopyWithImpl(this._self, this._then);

  final _NotExtended _self;
  final $Res Function(_NotExtended) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_NotExtended(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _NetworkAuthenticationRequired extends HttpFailure {
  const _NetworkAuthenticationRequired(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NetworkAuthenticationRequiredCopyWith<_NetworkAuthenticationRequired> get copyWith => __$NetworkAuthenticationRequiredCopyWithImpl<_NetworkAuthenticationRequired>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NetworkAuthenticationRequired&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$NetworkAuthenticationRequiredCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$NetworkAuthenticationRequiredCopyWith(_NetworkAuthenticationRequired value, $Res Function(_NetworkAuthenticationRequired) _then) = __$NetworkAuthenticationRequiredCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$NetworkAuthenticationRequiredCopyWithImpl<$Res>
    implements _$NetworkAuthenticationRequiredCopyWith<$Res> {
  __$NetworkAuthenticationRequiredCopyWithImpl(this._self, this._then);

  final _NetworkAuthenticationRequired _self;
  final $Res Function(_NetworkAuthenticationRequired) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_NetworkAuthenticationRequired(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SendTimeout extends HttpFailure {
  const _SendTimeout(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SendTimeoutCopyWith<_SendTimeout> get copyWith => __$SendTimeoutCopyWithImpl<_SendTimeout>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SendTimeout&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$SendTimeoutCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$SendTimeoutCopyWith(_SendTimeout value, $Res Function(_SendTimeout) _then) = __$SendTimeoutCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$SendTimeoutCopyWithImpl<$Res>
    implements _$SendTimeoutCopyWith<$Res> {
  __$SendTimeoutCopyWithImpl(this._self, this._then);

  final _SendTimeout _self;
  final $Res Function(_SendTimeout) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_SendTimeout(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ReceiveTimeout extends HttpFailure {
  const _ReceiveTimeout(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReceiveTimeoutCopyWith<_ReceiveTimeout> get copyWith => __$ReceiveTimeoutCopyWithImpl<_ReceiveTimeout>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReceiveTimeout&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$ReceiveTimeoutCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$ReceiveTimeoutCopyWith(_ReceiveTimeout value, $Res Function(_ReceiveTimeout) _then) = __$ReceiveTimeoutCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ReceiveTimeoutCopyWithImpl<$Res>
    implements _$ReceiveTimeoutCopyWith<$Res> {
  __$ReceiveTimeoutCopyWithImpl(this._self, this._then);

  final _ReceiveTimeout _self;
  final $Res Function(_ReceiveTimeout) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ReceiveTimeout(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _RequestCancelled extends HttpFailure {
  const _RequestCancelled(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RequestCancelledCopyWith<_RequestCancelled> get copyWith => __$RequestCancelledCopyWithImpl<_RequestCancelled>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RequestCancelled&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$RequestCancelledCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$RequestCancelledCopyWith(_RequestCancelled value, $Res Function(_RequestCancelled) _then) = __$RequestCancelledCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$RequestCancelledCopyWithImpl<$Res>
    implements _$RequestCancelledCopyWith<$Res> {
  __$RequestCancelledCopyWithImpl(this._self, this._then);

  final _RequestCancelled _self;
  final $Res Function(_RequestCancelled) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_RequestCancelled(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ConnectionError extends HttpFailure {
  const _ConnectionError(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConnectionErrorCopyWith<_ConnectionError> get copyWith => __$ConnectionErrorCopyWithImpl<_ConnectionError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConnectionError&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$ConnectionErrorCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$ConnectionErrorCopyWith(_ConnectionError value, $Res Function(_ConnectionError) _then) = __$ConnectionErrorCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ConnectionErrorCopyWithImpl<$Res>
    implements _$ConnectionErrorCopyWith<$Res> {
  __$ConnectionErrorCopyWithImpl(this._self, this._then);

  final _ConnectionError _self;
  final $Res Function(_ConnectionError) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ConnectionError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _NoInternet extends HttpFailure {
  const _NoInternet(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoInternetCopyWith<_NoInternet> get copyWith => __$NoInternetCopyWithImpl<_NoInternet>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoInternet&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$NoInternetCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$NoInternetCopyWith(_NoInternet value, $Res Function(_NoInternet) _then) = __$NoInternetCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$NoInternetCopyWithImpl<$Res>
    implements _$NoInternetCopyWith<$Res> {
  __$NoInternetCopyWithImpl(this._self, this._then);

  final _NoInternet _self;
  final $Res Function(_NoInternet) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_NoInternet(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ParsingError extends HttpFailure {
  const _ParsingError(final  String message): super._(message);
  



/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParsingErrorCopyWith<_ParsingError> get copyWith => __$ParsingErrorCopyWithImpl<_ParsingError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParsingError&&super == other&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,super.hashCode,message);



}

/// @nodoc
abstract mixin class _$ParsingErrorCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
  factory _$ParsingErrorCopyWith(_ParsingError value, $Res Function(_ParsingError) _then) = __$ParsingErrorCopyWithImpl;
@override @useResult
$Res call({
 String message
});




}
/// @nodoc
class __$ParsingErrorCopyWithImpl<$Res>
    implements _$ParsingErrorCopyWith<$Res> {
  __$ParsingErrorCopyWithImpl(this._self, this._then);

  final _ParsingError _self;
  final $Res Function(_ParsingError) _then;

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_ParsingError(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _Unknown extends HttpFailure {
  const _Unknown(final  String message): super._(message);
  



/// Create a copy of HttpFailure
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
abstract mixin class _$UnknownCopyWith<$Res> implements $HttpFailureCopyWith<$Res> {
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

/// Create a copy of HttpFailure
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(_Unknown(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
