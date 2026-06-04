---
name: domain_usecases
description: Aktivasi skill ini ketika user ingin membuat atau mengisi usecase di layer domain. Gunakan ketika user menyebut "/domain_usecases", "buat usecase", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Domain Usecases

Skill ini mengisi usecase di layer domain.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** repository abstract di `lib/features/{feature}/domain/repositories/`
2. **Baca** entity di `lib/features/{feature}/domain/entities/` untuk tahu return type
3. **Tulis** usecase class

## Template Usecase

```dart
// lib/features/{feature}/domain/usecases/{subfeature}/{subfeature}_{aksi}_usecase.dart
import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:flutter_clean_architecture/core/usecases/base_usecase.dart';
import 'package:flutter_clean_architecture/features/global/presentation/blocs/appstatus/appstatus_bloc.dart';
import 'package:flutter_clean_architecture/features/{feature}/domain/entities/{subfeature}/{subfeature}_{tujuan}_entity/{subfeature}_{tujuan}_entity.dart';
import 'package:flutter_clean_architecture/features/{feature}/domain/repositories/{subfeature}_repository.dart';

class {SubfeatureAksi}Usecase extends BaseUsecase {
  final {Subfeature}Repository {subfeature}Repository;
  {SubfeatureAksi}Usecase(AppStatusBloc appStatusBloc, this.{subfeature}Repository) : super(appStatusBloc);

  Future<Either<BaseFailure, {SubfeatureTujuan}Entity>> call(/* params */) {
    return callRepo(() => {subfeature}Repository.methodName(/* params */));
  }
}
```

## Aturan showLoading

- `showLoading: false` → untuk call background/init (tidak tampilkan loading spinner)
- `showLoading: true` (default) → untuk call dari interaksi user (tombol, form submit)

Contoh dengan `showLoading: false`:
```dart
return callRepo(() => repository.loadConfig(), showLoading: false);
```

## Aturan

- Usecase extends `BaseUsecase` — wajib
- Usecase **tidak boleh** tangkap exception — hanya forward Either dari repository
- Satu usecase per aksi (single responsibility)
- Dependency hanya ke repository abstract dan AppStatusBloc
- Nama file: `{subfeature}_{aksi}_usecase.dart`
