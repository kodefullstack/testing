---
name: domain_repositories
description: Aktivasi skill ini ketika user ingin membuat atau mengisi repository abstract di layer domain. Gunakan ketika user menyebut "/domain_repositories", "buat repository abstract", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Domain Repositories

Skill ini mengisi repository abstract di layer domain.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** entity di `lib/features/{feature}/domain/entities/` untuk tahu return type
2. **Tentukan** method signature berdasarkan usecase yang dibutuhkan
3. **Tulis** repository abstract class

## Template Repository Abstract

```dart
// lib/features/{feature}/domain/repositories/{subfeature}_repository.dart
import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:flutter_clean_architecture/features/{feature}/domain/entities/{subfeature}/{subfeature}_{tujuan}_entity/{subfeature}_{tujuan}_entity.dart';

abstract class {Subfeature}Repository {
  Future<Either<BaseFailure, {SubfeatureTujuan}Entity>> methodName(/* params */);
}
```

## Aturan

- Repository abstract hanya boleh import dari `core` dan sesama `domain`
- Return type selalu `Future<Either<BaseFailure, T>>` untuk operasi yang bisa gagal
- File langsung di `repositories/` tanpa subfolder subfeature
- Satu repository per subfeature
- Method signature harus match dengan yang akan di-implement di data layer
