import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'http_failure.freezed.dart';

@freezed
abstract class HttpFailure extends BaseHttpFailure with _$HttpFailure {
  const HttpFailure._(String message) : super(message);

  // 2xx Success
  const factory HttpFailure.ok(String message) = _Ok;
  const factory HttpFailure.created(String message) = _Created;
  const factory HttpFailure.accepted(String message) = _Accepted;
  const factory HttpFailure.noContent(String message) = _NoContent;

  // 4xx Client Errors
  const factory HttpFailure.badRequest(String message) = _BadRequest;
  const factory HttpFailure.unAuthorized(String message) = _UnAuthorized;
  const factory HttpFailure.paymentRequired(String message) = _PaymentRequired;
  const factory HttpFailure.forbidden(String message) = _Forbidden;
  const factory HttpFailure.notFound(String message) = _NotFound;
  const factory HttpFailure.methodNotAllowed(String message) = _MethodNotAllowed;
  const factory HttpFailure.notAcceptable(String message) = _NotAcceptable;
  const factory HttpFailure.proxyAuthenticationRequired(String message) = _ProxyAuthenticationRequired;
  const factory HttpFailure.requestTimeout(String message) = _RequestTimeout;
  const factory HttpFailure.conflict(String message) = _Conflict;
  const factory HttpFailure.gone(String message) = _Gone;
  const factory HttpFailure.lengthRequired(String message) = _LengthRequired;
  const factory HttpFailure.preconditionFailed(String message) = _PreconditionFailed;
  const factory HttpFailure.payloadTooLarge(String message) = _PayloadTooLarge;
  const factory HttpFailure.uriTooLong(String message) = _UriTooLong;
  const factory HttpFailure.unsupportedMediaType(String message) = _UnsupportedMediaType;
  const factory HttpFailure.rangeNotSatisfiable(String message) = _RangeNotSatisfiable;
  const factory HttpFailure.expectationFailed(String message) = _ExpectationFailed;
  const factory HttpFailure.imATeapot(String message) = _ImATeapot;
  const factory HttpFailure.unprocessableEntity(String message) = _UnprocessableEntity;
  const factory HttpFailure.locked(String message) = _Locked;
  const factory HttpFailure.failedDependency(String message) = _FailedDependency;
  const factory HttpFailure.upgradeRequired(String message) = _UpgradeRequired;
  const factory HttpFailure.preconditionRequired(String message) = _PreconditionRequired;
  const factory HttpFailure.tooManyRequests(String message) = _TooManyRequests;
  const factory HttpFailure.requestHeaderFieldsTooLarge(String message) = _RequestHeaderFieldsTooLarge;
  const factory HttpFailure.unavailableForLegalReasons(String message) = _UnavailableForLegalReasons;
  const factory HttpFailure.certificateError(String message) = _CertificateError;

  // 5xx Server Errors
  const factory HttpFailure.internalServerError(String message) = _InternalServerError;
  const factory HttpFailure.notImplemented(String message) = _NotImplemented;
  const factory HttpFailure.badGateway(String message) = _BadGateway;
  const factory HttpFailure.serviceUnavailable(String message) = _ServiceUnavailable;
  const factory HttpFailure.gatewayTimeout(String message) = _GatewayTimeout;
  const factory HttpFailure.httpVersionNotSupported(String message) = _HttpVersionNotSupported;
  const factory HttpFailure.insufficientStorage(String message) = _InsufficientStorage;
  const factory HttpFailure.loopDetected(String message) = _LoopDetected;
  const factory HttpFailure.notExtended(String message) = _NotExtended;
  const factory HttpFailure.networkAuthenticationRequired(String message) = _NetworkAuthenticationRequired;

  // Dio-specific errors
  const factory HttpFailure.sendTimeout(String message) = _SendTimeout;
  const factory HttpFailure.receiveTimeout(String message) = _ReceiveTimeout;
  const factory HttpFailure.requestCancelled(String message) = _RequestCancelled;
  const factory HttpFailure.connectionError(String message) = _ConnectionError;
  const factory HttpFailure.noInternet(String message) = _NoInternet;
  const factory HttpFailure.parsingError(String message) = _ParsingError;

  // Unknown
  const factory HttpFailure.unknown(String message) = _Unknown;
}
