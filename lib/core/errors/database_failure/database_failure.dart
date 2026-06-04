import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'database_failure.freezed.dart';

@freezed
abstract class DatabaseFailure extends BaseDataFailure with _$DatabaseFailure {
  const DatabaseFailure._(String message) : super(message);

  const factory DatabaseFailure.insertError(String message) = _InsertError;
  const factory DatabaseFailure.updateError(String message) = _UpdateError;
  const factory DatabaseFailure.deleteError(String message) = _DeleteError;
  const factory DatabaseFailure.queryError(String message) = _QueryError;
  const factory DatabaseFailure.openError(String message) = _OpenError;
  const factory DatabaseFailure.constraintViolation(String message) = _ConstraintViolation;
  const factory DatabaseFailure.unknown(String message) = _Unknown;
}
