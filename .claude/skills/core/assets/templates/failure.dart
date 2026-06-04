// Template: Failure Type Baru (Freezed)
// Simpan di: lib/core/errors/{type}_failure/{type}_failure.dart
// Ganti: {type} → snake_case, {Type} → PascalCase

import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part '{type}_failure.freezed.dart';

@freezed
class {Type}Failure extends BaseFailure with _${Type}Failure {
  const {Type}Failure._();

  const factory {Type}Failure.typeAError(String message) = _TypeAError;
  const factory {Type}Failure.typeBError(String message) = _TypeBError;
  const factory {Type}Failure.unknown(String message) = _Unknown;

  @override
  String get message => when(
    typeAError: (msg) => msg,
    typeBError: (msg) => msg,
    unknown: (msg) => msg,
  );
}
