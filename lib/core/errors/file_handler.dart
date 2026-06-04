import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/errors/exception.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:flutter_clean_architecture/core/errors/file_failure/file_failure.dart';

/// Mixin untuk menangani error file system, gallery, camera di repository layer.
///
/// Cara pakai:
/// ```dart
/// class MediaRepositoryImpl with FileHandler implements MediaRepository {
///   Future<Either<BaseFailure, File>> pickImage() {
///     return callFile(() async {
///       final result = await ImagePicker().pickImage(source: ImageSource.gallery);
///       if (result == null) throw FileException('No file selected', FileErrorType.notFound);
///       return File(result.path);
///     });
///   }
/// }
/// ```
mixin FileHandler {
  static const Map<FileErrorType, FileFailure Function(String)> _typeMap = {
    FileErrorType.notFound: FileFailure.notFound,
    FileErrorType.permissionDenied: FileFailure.permissionDenied,
    FileErrorType.unsupportedFormat: FileFailure.unsupportedFormat,
    FileErrorType.tooLarge: FileFailure.tooLarge,
    FileErrorType.unknown: FileFailure.unknown,
  };

  Future<Either<BaseFailure, T>> callFile<T>(
    Future<T> Function() call,
  ) async {
    try {
      final result = await call();
      return Right(result);
    } on FileException catch (e) {
      final factory = _typeMap[e.type] ?? FileFailure.unknown;
      return Left(factory(e.message));
    } on PathNotFoundException catch (e) {
      return Left(FileFailure.notFound(e.message));
    } on FileSystemException catch (e) {
      return Left(_mapFileSystemException(e));
    } on FormatException catch (e) {
      return Left(FileFailure.unsupportedFormat(e.message));
    } catch (e) {
      final msg = e.toString().toLowerCase();
      if (msg.contains('permission') || msg.contains('denied')) {
        return Left(FileFailure.permissionDenied('Permission denied: $e'));
      }
      return Left(FileFailure.unknown(e.toString()));
    }
  }

  FileFailure _mapFileSystemException(FileSystemException e) {
    final msg = e.message.toLowerCase();

    if (msg.contains('no such file') || msg.contains('not found')) {
      return FileFailure.notFound(e.message);
    }
    if (msg.contains('permission') || msg.contains('denied') || msg.contains('access')) {
      return FileFailure.permissionDenied(e.message);
    }

    return FileFailure.unknown(e.message);
  }
}
