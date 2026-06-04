---
name: core
description: Aktivasi skill ini ketika user ingin menambah exception, failure, handler mixin, atau constants baru di layer core. Gunakan ketika user menyebut "/core", "tambah exception", "tambah failure", "tambah konstanta", atau saat ada kebutuhan core baru dari feature.
---

# Skill: Core

Skill ini mengelola layer core: exception types, failure types, handler mixins, dan constants.

## Kapan Digunakan

- Menambah tipe exception baru (contoh: `BluetoothException`, `CameraException`)
- Menambah tipe failure baru (contoh: `BluetoothFailure`, `CameraFailure`)
- Menambah handler mixin baru untuk datasource
- Menambah konstanta baru (`ApiConstants`, `MessageConstants`, `ErrorConstants`)

## Lokasi File Core

```
lib/core/
├── constants/
│   ├── api_constants.dart       ← status code HTTP
│   ├── error_constants.dart     ← string untuk DataException statusCode
│   ├── message_constants.dart   ← pesan error user-facing
│   └── storage_constants.dart   ← key SharedPreferences
├── errors/
│   ├── exception.dart           ← semua exception type
│   ├── exception_throw.dart     ← mixin callApi(), callExternalApi()
│   ├── exception_handler.dart   ← mixin callSource()
│   ├── database_handler.dart    ← mixin callDatabase()
│   ├── file_handler.dart        ← mixin callFile()
│   ├── failure.dart             ← BaseFailure abstract
│   ├── http_failure/            ← HttpFailure freezed
│   ├── data_failure/            ← DataFailure freezed
│   ├── database_failure/        ← DatabaseFailure freezed
│   └── file_failure/            ← FileFailure freezed
└── usecases/
    └── base_usecase.dart        ← callRepo() dengan showLoading
```

## Template Exception Baru

```dart
// Di lib/core/errors/exception.dart — tambahkan di bawah exception terakhir

enum {Type}ErrorType { typeA, typeB, unknown }

class {Type}Exception implements Exception {
  final String message;
  final {Type}ErrorType type;
  const {Type}Exception(this.type, [this.message = '']);
}
```

## Template Failure Baru (Freezed)

```dart
// lib/core/errors/{type}_failure/{type}_failure.dart
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part '{type}_failure.freezed.dart';

@freezed
class {Type}Failure extends BaseFailure with _${Type}Failure {
  const factory {Type}Failure.typeAError(String message) = _TypeAError;
  const factory {Type}Failure.typeBError(String message) = _TypeBError;
  const factory {Type}Failure.unknown(String message) = _Unknown;
}
```

## Template Handler Mixin Baru

```dart
// lib/core/errors/{type}_handler.dart
import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/errors/exception.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:flutter_clean_architecture/core/errors/{type}_failure/{type}_failure.dart';

mixin {Type}Handler {
  Future<Either<BaseFailure, T>> call{Type}<T>(Future<Either<BaseFailure, T>> Function() call) async {
    try {
      return await call();
    } on {Type}Exception catch (e) {
      switch (e.type) {
        case {Type}ErrorType.typeA:
          return Left({Type}Failure.typeAError(e.message));
        case {Type}ErrorType.typeB:
          return Left({Type}Failure.typeBError(e.message));
        case {Type}ErrorType.unknown:
          return Left({Type}Failure.unknown(e.message));
      }
    } catch (e) {
      return Left({Type}Failure.unknown(e.toString()));
    }
  }
}
```

## Setelah Tambah Failure Baru

1. Jalankan `dart run build_runner build --delete-conflicting-outputs`
2. Update `callSource()` di `exception_handler.dart` untuk catch exception baru
3. Tambahkan pesan di `message_constants.dart` jika perlu

## Aturan

- Exception → dilempar di **datasource**
- Failure → dikembalikan oleh **repository** via handler mixin
- Usecase dan bloc **tidak** boleh tangkap exception langsung
- Failure baru harus ditambahkan ke `callSource()` di `exception_handler.dart`

## Referensi

Lihat `references/core_guide.md` untuk panduan lengkap arsitektur exception/failure.
