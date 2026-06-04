---
name: data_repositories
description: Aktivasi skill ini ketika user ingin membuat atau mengisi repository impl di layer data. Gunakan ketika user menyebut "/data_repositories", "buat repository impl", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Data Repositories

Skill ini mengisi repository impl di layer data.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** repository abstract di `lib/features/{feature}/domain/repositories/`
2. **Baca** datasource abstract di `lib/features/{feature}/data/datasources/{subfeature}/`
3. **Baca** model di `lib/features/{feature}/data/models/` untuk tahu mapping
4. **Tulis** repository impl yang implements repository abstract

## Template Repository Impl

```dart
// lib/features/{feature}/data/repositories/{subfeature}_repository_impl.dart
import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/errors/exception_handler.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:flutter_clean_architecture/features/{feature}/data/datasources/{subfeature}/{subfeature}_datasource.dart';
import 'package:flutter_clean_architecture/features/{feature}/domain/entities/{subfeature}/{subfeature}_{tujuan}_entity/{subfeature}_{tujuan}_entity.dart';
import 'package:flutter_clean_architecture/features/{feature}/domain/repositories/{subfeature}_repository.dart';

class {Subfeature}RepositoryImpl with ExceptionHandler implements {Subfeature}Repository {
  final {Subfeature}Datasource {subfeature}Datasource;
  {Subfeature}RepositoryImpl(this.{subfeature}Datasource);

  @override
  Future<Either<BaseFailure, {SubfeatureTujuan}Entity>> methodName() {
    return callSource(() async {
      final model = await {subfeature}Datasource.methodName();
      return Right(model.toEntity());
    });
  }
}
```

## Aturan

- Repository impl **wajib** pakai `callSource()` dari `ExceptionHandler` mixin
- Implements repository abstract dari domain layer
- Dependency hanya ke datasource abstract (bukan impl)
- Konversi model ke entity via `model.toEntity()` di dalam `callSource()`
- File langsung di `repositories/` tanpa subfolder subfeature
