---
name: injector
description: Aktivasi skill ini ketika user ingin mendaftarkan dependency ke GetIt di app_injections.dart. Gunakan ketika user menyebut "/injector", "daftarkan dependency", "register getit", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Injector

Skill ini mendaftarkan dependency ke GetIt di `lib/core/app_injections.dart`.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** `lib/core/app_injections.dart` untuk lihat pola yang sudah ada
2. **Tambahkan** fungsi `set{Feature}Dependencies()` baru di bawah fungsi yang sudah ada
3. **Panggil** fungsi baru tersebut dari `getDependencies()`

## Urutan Registrasi (Wajib)

```
1. Datasource   → registerLazySingleton<{Subfeature}Datasource>
2. Repository   → registerLazySingleton<{Subfeature}Repository>
3. Usecase(s)   → registerLazySingleton<{SubfeatureAksi}Usecase>  (satu per usecase)
4. Bloc         → registerLazySingleton<{Subfeature}Bloc>
```

## Template

```dart
// Tambahkan di lib/core/app_injections.dart

// Di dalam getDependencies():
set{Feature}Dependencies(config, getIt);

// Fungsi baru:
set{Feature}Dependencies(ConfigEnv config, GetIt getIt) async {
  getIt.registerLazySingleton<{Subfeature}Datasource>(
    () => {Subfeature}DatasourceImpl(getIt<Dio>(), getIt<SharedPreferences>()),
  );

  getIt.registerLazySingleton<{Subfeature}Repository>(
    () => {Subfeature}RepositoryImpl(getIt<{Subfeature}Datasource>()),
  );

  getIt.registerLazySingleton<{SubfeatureAksi}Usecase>(
    () => {SubfeatureAksi}Usecase(getIt<AppStatusBloc>(), getIt<{Subfeature}Repository>()),
  );

  getIt.registerLazySingleton<{Subfeature}Bloc>(
    () => {Subfeature}Bloc(getIt<{SubfeatureAksi}Usecase>()),
  );
}
```

## Import yang Dibutuhkan

```dart
import 'package:flutter_clean_architecture/features/{feature}/data/datasources/{subfeature}/{subfeature}_datasource.dart';
import 'package:flutter_clean_architecture/features/{feature}/data/datasources/{subfeature}/{subfeature}_datasource_impl.dart';
import 'package:flutter_clean_architecture/features/{feature}/data/repositories/{subfeature}_repository_impl.dart';
import 'package:flutter_clean_architecture/features/{feature}/domain/repositories/{subfeature}_repository.dart';
import 'package:flutter_clean_architecture/features/{feature}/domain/usecases/{subfeature}/{subfeature}_{aksi}_usecase.dart';
import 'package:flutter_clean_architecture/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_bloc.dart';
```

## Aturan

- Selalu gunakan `registerLazySingleton` kecuali ada alasan kuat (misal: perlu fresh instance)
- Datasource dan Repository didaftarkan sebagai **abstract type** (`ThemeDatasource`, bukan `ThemeDatasourceImpl`)
- Jangan duplikasi registrasi — cek dulu apakah sudah ada
- Jika feature punya banyak usecase, daftarkan semua sebelum Bloc

## Referensi

Lihat `references/injector_guide.md` untuk panduan lengkap dan contoh dari feature `theme`.
