import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/constants/api_constants.dart';
import 'package:flutter_clean_architecture/core/constants/error_constants.dart';
import 'package:flutter_clean_architecture/core/constants/message_constants.dart';
import 'package:flutter_clean_architecture/core/errors/data_failure/data_failure.dart';
import 'package:flutter_clean_architecture/core/errors/database_failure/database_failure.dart';
import 'package:flutter_clean_architecture/core/errors/exception.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:flutter_clean_architecture/core/errors/file_failure/file_failure.dart';
import 'package:flutter_clean_architecture/core/errors/http_failure/http_failure.dart';

mixin ExceptionHandler {
  Future<Either<BaseFailure, T>> callSource<T>(Future<Either<BaseFailure, T>> Function() call) async {
    try {
      var result = await call();
      return result;
    } on HTTPException catch (e) {
      switch (e.statusCode) {
        // 4xx Client Errors
        case ApiConstants.statusBadRequest:
          return Left(HttpFailure.badRequest(e.message));
        case ApiConstants.statusUnauthorized:
          return const Left(HttpFailure.unAuthorized(MessageConstants.unAuthorized));
        case ApiConstants.statusPaymentRequired:
          return const Left(HttpFailure.paymentRequired(MessageConstants.paymentRequired));
        case ApiConstants.statusForbidden:
          return const Left(HttpFailure.forbidden(MessageConstants.forbidden));
        case ApiConstants.statusNotFound:
          return const Left(HttpFailure.notFound(MessageConstants.notFound));
        case ApiConstants.statusMethodNotAllowed:
          return const Left(HttpFailure.methodNotAllowed(MessageConstants.methodNotAllowed));
        case ApiConstants.statusNotAcceptable:
          return const Left(HttpFailure.notAcceptable(MessageConstants.notAcceptable));
        case ApiConstants.statusProxyAuthenticationRequired:
          return const Left(HttpFailure.proxyAuthenticationRequired(MessageConstants.proxyAuthenticationRequired));
        case ApiConstants.statusRequestTimeout:
          return const Left(HttpFailure.requestTimeout(MessageConstants.requestTimeout));
        case ApiConstants.statusConflict:
          return const Left(HttpFailure.conflict(MessageConstants.conflict));
        case ApiConstants.statusGone:
          return const Left(HttpFailure.gone(MessageConstants.gone));
        case ApiConstants.statusLengthRequired:
          return const Left(HttpFailure.lengthRequired(MessageConstants.lengthRequired));
        case ApiConstants.statusPreconditionFailed:
          return const Left(HttpFailure.preconditionFailed(MessageConstants.preconditionFailed));
        case ApiConstants.statusPayloadTooLarge:
          return const Left(HttpFailure.payloadTooLarge(MessageConstants.payloadTooLarge));
        case ApiConstants.statusUriTooLong:
          return const Left(HttpFailure.uriTooLong(MessageConstants.uriTooLong));
        case ApiConstants.statusUnsupportedMediaType:
          return const Left(HttpFailure.unsupportedMediaType(MessageConstants.unsupportedMediaType));
        case ApiConstants.statusRangeNotSatisfiable:
          return const Left(HttpFailure.rangeNotSatisfiable(MessageConstants.rangeNotSatisfiable));
        case ApiConstants.statusExpectationFailed:
          return const Left(HttpFailure.expectationFailed(MessageConstants.expectationFailed));
        case ApiConstants.statusImATeapot:
          return const Left(HttpFailure.imATeapot(MessageConstants.imATeapot));
        case ApiConstants.statusUnprocessableEntity:
          return const Left(HttpFailure.unprocessableEntity(MessageConstants.unprocessableEntity));
        case ApiConstants.statusLocked:
          return const Left(HttpFailure.locked(MessageConstants.locked));
        case ApiConstants.statusFailedDependency:
          return const Left(HttpFailure.failedDependency(MessageConstants.failedDependency));
        case ApiConstants.statusUpgradeRequired:
          return const Left(HttpFailure.upgradeRequired(MessageConstants.upgradeRequired));
        case ApiConstants.statusPreconditionRequired:
          return const Left(HttpFailure.preconditionRequired(MessageConstants.preconditionRequired));
        case ApiConstants.statusTooManyRequests:
          return const Left(HttpFailure.tooManyRequests(MessageConstants.tooManyRequests));
        case ApiConstants.statusRequestHeaderFieldsTooLarge:
          return const Left(HttpFailure.requestHeaderFieldsTooLarge(MessageConstants.requestHeaderFieldsTooLarge));
        case ApiConstants.statusUnavailableForLegalReasons:
          return const Left(HttpFailure.unavailableForLegalReasons(MessageConstants.unavailableForLegalReasons));
        case ApiConstants.statusBadCertificate:
          return const Left(HttpFailure.certificateError(MessageConstants.certificateError));

        // 5xx Server Errors
        case ApiConstants.statusInternalServerError:
          return const Left(HttpFailure.internalServerError(MessageConstants.internalServerError));
        case ApiConstants.statusNotImplemented:
          return const Left(HttpFailure.notImplemented(MessageConstants.notImplemented));
        case ApiConstants.statusBadGateway:
          return const Left(HttpFailure.badGateway(MessageConstants.badGateway));
        case ApiConstants.statusServiceUnavailable:
          return const Left(HttpFailure.serviceUnavailable(MessageConstants.serviceUnavailable));
        case ApiConstants.statusGatewayTimeout:
          return const Left(HttpFailure.gatewayTimeout(MessageConstants.gatewayTimeout));
        case ApiConstants.statusHttpVersionNotSupported:
          return const Left(HttpFailure.httpVersionNotSupported(MessageConstants.httpVersionNotSupported));
        case ApiConstants.statusInsufficientStorage:
          return const Left(HttpFailure.insufficientStorage(MessageConstants.insufficientStorage));
        case ApiConstants.statusLoopDetected:
          return const Left(HttpFailure.loopDetected(MessageConstants.loopDetected));
        case ApiConstants.statusNotExtended:
          return const Left(HttpFailure.notExtended(MessageConstants.notExtended));
        case ApiConstants.statusNetworkAuthenticationRequired:
          return const Left(HttpFailure.networkAuthenticationRequired(MessageConstants.networkAuthenticationRequired));

        // Dio-specific errors
        case ApiConstants.statusSendTimeout:
          return const Left(HttpFailure.sendTimeout(MessageConstants.sendTimeout));
        case ApiConstants.statusReceiveTimeout:
          return const Left(HttpFailure.receiveTimeout(MessageConstants.receiveTimeout));
        case ApiConstants.statusRequestCancelled:
          return const Left(HttpFailure.requestCancelled(MessageConstants.requestCancelled));
        case ApiConstants.statusConnectionError:
          return const Left(HttpFailure.connectionError(MessageConstants.connectionError));
        case ApiConstants.statusNoInternet:
          return const Left(HttpFailure.noInternet(MessageConstants.noInternet));
        case ApiConstants.statusParsingError:
          return const Left(HttpFailure.parsingError(MessageConstants.parsingError));

        // 2xx Success (should not normally reach here, but handle gracefully)
        case ApiConstants.statusOk:
        case ApiConstants.statusCreated:
        case ApiConstants.statusAccepted:
        case ApiConstants.statusNoContent:
          return const Left(HttpFailure.unknown("Success status in error handler"));

        default:
          return const Left(HttpFailure.unknown(MessageConstants.httpException));
      }
    } on DataException catch (e) {
      if (e.statusCode == ErrorConstants.dataExceptionParsingError) {
        return Left(DataFailure.parsingError(e.message.isNotEmpty ? e.message : MessageConstants.parsingError));
      }
      return Left(DataFailure.unknownError(e.message.isNotEmpty ? e.message : MessageConstants.httpException));
    } on DatabaseException catch (e) {
      switch (e.type) {
        case DatabaseErrorType.insert:
          return Left(DatabaseFailure.insertError(e.message));
        case DatabaseErrorType.update:
          return Left(DatabaseFailure.updateError(e.message));
        case DatabaseErrorType.delete:
          return Left(DatabaseFailure.deleteError(e.message));
        case DatabaseErrorType.query:
          return Left(DatabaseFailure.queryError(e.message));
        case DatabaseErrorType.open:
          return Left(DatabaseFailure.openError(e.message));
        case DatabaseErrorType.constraintViolation:
          return Left(DatabaseFailure.constraintViolation(e.message));
        case DatabaseErrorType.unknown:
          return Left(DatabaseFailure.unknown(e.message));
      }
    } on FileException catch (e) {
      switch (e.type) {
        case FileErrorType.notFound:
          return Left(FileFailure.notFound(e.message));
        case FileErrorType.permissionDenied:
          return Left(FileFailure.permissionDenied(e.message));
        case FileErrorType.unsupportedFormat:
          return Left(FileFailure.unsupportedFormat(e.message));
        case FileErrorType.tooLarge:
          return Left(FileFailure.tooLarge(e.message));
        case FileErrorType.unknown:
          return Left(FileFailure.unknown(e.message));
      }
    } catch (e) {
      return Left(HttpFailure.unknown(e.toString()));
    }
  }
}
