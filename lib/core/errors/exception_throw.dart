import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_clean_architecture/core/constants/api_constants.dart';
import 'package:flutter_clean_architecture/core/constants/storage_constants.dart';
import 'package:flutter_clean_architecture/core/errors/exception.dart';
import 'package:shared_preferences/shared_preferences.dart';

mixin ExceptionThrow {
  SharedPreferences? get prefs => null;

  /// Untuk internal API dengan wrapper body `status`/`status_code`.
  /// Validasi HTTP status code + cek field status di body response.
  Future<dynamic> callApi(
    Future<Response<dynamic>> Function() request,
    void Function(Map<String, dynamic>) onSuccess,
  ) async {
    try {
      final response = await request();
      final statusCode = response.statusCode;

      if (statusCode == null) {
        throw HTTPException(ApiConstants.statusHttpUnknown, response.statusMessage ?? ApiConstants.statusHttpUnknownMessage);
      }

      if (response.headers.map.keys.contains('access_token')) {
        final accessToken = response.headers.value('access_token');
        if (accessToken != null) saveAccessToken(accessToken);
      }

      if (statusCode >= 200 && statusCode <= 299) {
        final respMap = response.data as Map<String, dynamic>;
        final isSuccess = respMap[ApiConstants.keyResponseStatus] == ApiConstants.valResponseSuccess ||
            respMap[ApiConstants.keyResponseStatusCode] == ApiConstants.valResponse200;

        if (!isSuccess) {
          throw HTTPException(ApiConstants.statusBadRequest, respMap['status_desc'] ?? 'Bad Request');
        }

        if (respMap[ApiConstants.keyAccessToken] != null) {
          extractAccessToken(respMap[ApiConstants.keyAccessToken]);
        }

        onSuccess(respMap);
        return jsonEncode(respMap);
      }

      throw HTTPException(statusCode, response.statusMessage ?? ApiConstants.statusHttpUnknownMessage);
    } on DioException catch (e) {
      throw _mapDioException(e);
    } on HTTPException catch (_) {
      rethrow;
    } on FormatException catch (e) {
      throw HTTPException(ApiConstants.statusParsingError, e.message);
    } on JsonUnsupportedObjectError catch (e) {
      throw HTTPException(ApiConstants.statusParsingError, e.toString());
    } catch (e) {
      throw HTTPException(ApiConstants.statusHttpUnknown, ApiConstants.statusHttpUnknownMessage);
    }
  }

  /// Untuk external API yang tidak punya wrapper body `status`/`status_code`.
  /// Hanya validasi HTTP status code, lalu return data mentah.
  Future<Map<String, dynamic>> callExternalApi(
    Future<Response<dynamic>> Function() request,
  ) async {
    try {
      final response = await request();
      final statusCode = response.statusCode ?? ApiConstants.statusHttpUnknown;

      if (statusCode >= 200 && statusCode <= 299) {
        return response.data as Map<String, dynamic>;
      }

      throw HTTPException(statusCode, response.statusMessage ?? ApiConstants.statusHttpUnknownMessage);
    } on DioException catch (e) {
      throw _mapDioException(e);
    } on HTTPException catch (_) {
      rethrow;
    } on FormatException catch (e) {
      throw HTTPException(ApiConstants.statusParsingError, e.message);
    } catch (e) {
      throw HTTPException(ApiConstants.statusHttpUnknown, ApiConstants.statusHttpUnknownMessage);
    }
  }

  /// Untuk operasi LOCAL DATABASE (sqflite).
  /// Jalankan [operation] di try, error apa pun dibungkus jadi [DatabaseException].
  /// Tidak pernah menelan error jadi null; selalu rethrow sebagai DatabaseException.
  Future<T> callLocal<T>(Future<T> Function() operation) async {
    try {
      return await operation();
    } on DatabaseException catch (_) {
      rethrow;
    } catch (e) {
      throw DatabaseException(e.toString(), DatabaseErrorType.unknown);
    }
  }

  /// Untuk operasi FILE I/O (dart:io File, path).
  /// Jalankan [operation] di try, error I/O dibungkus jadi [FileException].
  /// Map [FileSystemException] ke [FileErrorType] yang sesuai.
  Future<T> callFile<T>(Future<T> Function() operation) async {
    try {
      return await operation();
    } on FileException catch (_) {
      rethrow;
    } on PathNotFoundException catch (e) {
      throw FileException(e.message, FileErrorType.notFound);
    } on FileSystemException catch (e) {
      final type = e.osError?.errorCode == 13 ? FileErrorType.permissionDenied : FileErrorType.unknown;
      throw FileException(e.message, type);
    } catch (e) {
      throw FileException(e.toString(), FileErrorType.unknown);
    }
  }

  /// Konversi semua jenis DioException ke HTTPException dengan status code konsisten.
  HTTPException _mapDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return HTTPException(ApiConstants.statusRequestTimeout, e.message ?? ApiConstants.statusHttpUnknownMessage);
      case DioExceptionType.sendTimeout:
        return HTTPException(ApiConstants.statusSendTimeout, e.message ?? ApiConstants.statusHttpUnknownMessage);
      case DioExceptionType.receiveTimeout:
        return HTTPException(ApiConstants.statusReceiveTimeout, e.message ?? ApiConstants.statusHttpUnknownMessage);
      case DioExceptionType.badCertificate:
        return HTTPException(ApiConstants.statusBadCertificate, e.message ?? ApiConstants.statusHttpUnknownMessage);
      case DioExceptionType.badResponse:
        return HTTPException(e.response?.statusCode ?? ApiConstants.statusHttpUnknown, e.message ?? ApiConstants.statusHttpUnknownMessage);
      case DioExceptionType.cancel:
        return HTTPException(ApiConstants.statusRequestCancelled, e.message ?? ApiConstants.statusRequestCancelledMessage);
      case DioExceptionType.connectionError:
        if (e.error is SocketException) {
          return HTTPException(ApiConstants.statusNoInternet, ApiConstants.statusNoInternetMessage);
        }
        return HTTPException(ApiConstants.statusConnectionError, e.message ?? ApiConstants.statusConnectionErrorMessage);
      case DioExceptionType.unknown:
        if (e.error is SocketException) {
          return HTTPException(ApiConstants.statusNoInternet, ApiConstants.statusNoInternetMessage);
        }
        return HTTPException(ApiConstants.statusHttpUnknown, e.message ?? ApiConstants.statusHttpUnknownMessage);
    }
  }

  void extractAccessToken(String accessToken) {
    final jwt = accessToken.split('.');
    if (jwt.length == 3) {
      final payload = base64Decode(base64.normalize(jwt[1]));
      final payloadObj = jsonDecode(utf8.decode(payload));
      prefs?.setString(StorageConstants.keyAccessToken, payloadObj['jti']);
      prefs?.setString(StorageConstants.keyTokenId, payloadObj['iss']);
    }
  }

  void saveAccessToken(String token) {
    prefs?.setString(StorageConstants.keyAccessToken, token);
  }
}
