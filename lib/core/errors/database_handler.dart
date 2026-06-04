import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/errors/database_failure/database_failure.dart';
import 'package:flutter_clean_architecture/core/errors/exception.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';

/// Mixin untuk menangani error SQLite / database di repository layer.
///
/// Cara pakai:
/// ```dart
/// class MyRepositoryImpl with DatabaseHandler implements MyRepository {
///   Future<Either<BaseFailure, List<MyEntity>>> getAll() {
///     return callDatabase(() async {
///       final rows = await db.query('my_table');
///       return rows.map((r) => MyModel.fromMap(r).toEntity()).toList();
///     });
///   }
/// }
/// ```
/// Lempar DatabaseException dengan tipe yang sesuai dari datasource:
/// ```dart
/// throw DatabaseException('UNIQUE constraint failed', DatabaseErrorType.constraintViolation);
/// throw DatabaseException('Failed to open db', DatabaseErrorType.open);
/// ```
mixin DatabaseHandler {
  Future<Either<BaseFailure, T>> callDatabase<T>(
    Future<T> Function() call,
  ) async {
    try {
      final result = await call();
      return Right(result);
    } on DatabaseException catch (e) {
      return Left(_mapDatabaseException(e));
    } on FileSystemException catch (e) {
      // sqflite menyimpan file .db — bisa throw FileSystemException saat open
      return Left(DatabaseFailure.openError(e.message));
    } on FormatException catch (e) {
      return Left(DatabaseFailure.queryError(e.message));
    } on ArgumentError catch (e) {
      return Left(DatabaseFailure.queryError(e.toString()));
    } on StateError catch (e) {
      // Thrown saat query ke db yang sudah di-close
      return Left(DatabaseFailure.openError(e.message));
    } catch (e) {
      return Left(DatabaseFailure.unknown(e.toString()));
    }
  }

  DatabaseFailure _mapDatabaseException(DatabaseException e) {
    switch (e.type) {
      case DatabaseErrorType.insert:
        return DatabaseFailure.insertError(e.message);
      case DatabaseErrorType.update:
        return DatabaseFailure.updateError(e.message);
      case DatabaseErrorType.delete:
        return DatabaseFailure.deleteError(e.message);
      case DatabaseErrorType.query:
        return DatabaseFailure.queryError(e.message);
      case DatabaseErrorType.open:
        return DatabaseFailure.openError(e.message);
      case DatabaseErrorType.constraintViolation:
        return DatabaseFailure.constraintViolation(e.message);
      case DatabaseErrorType.unknown:
        return DatabaseFailure.unknown(e.message);
    }
  }
}
