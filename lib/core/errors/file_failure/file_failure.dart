import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'file_failure.freezed.dart';

@freezed
abstract class FileFailure extends BaseDataFailure with _$FileFailure {
  const FileFailure._(String message) : super(message);

  const factory FileFailure.notFound(String message) = _NotFound;
  const factory FileFailure.permissionDenied(String message) = _PermissionDenied;
  const factory FileFailure.unsupportedFormat(String message) = _UnsupportedFormat;
  const factory FileFailure.tooLarge(String message) = _TooLarge;
  const factory FileFailure.unknown(String message) = _Unknown;
}
