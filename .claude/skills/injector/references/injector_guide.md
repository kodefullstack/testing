# Injector Guide

Panduan mendaftarkan dependency ke GetIt di `app_injections.dart`.

## Urutan Registrasi

```
1. Datasource  (abstract type)
2. Repository  (abstract type)
3. Usecase(s)  (concrete type)
4. Bloc        (concrete type)
```

## Pattern

```dart
setXxxDependencies(ConfigEnv config, GetIt getIt) async {
  // 1. Datasource — gunakan abstract type sebagai key
  getIt.registerLazySingleton<XxxDatasource>(
    () => XxxDatasourceImpl(getIt<Dio>(), getIt<SharedPreferences>()),
  );

  // 2. Repository — gunakan abstract type sebagai key
  getIt.registerLazySingleton<XxxRepository>(
    () => XxxRepositoryImpl(getIt<XxxDatasource>()),
  );

  // 3. Usecase(s)
  getIt.registerLazySingleton<XxxLoadUsecase>(
    () => XxxLoadUsecase(getIt<AppStatusBloc>(), getIt<XxxRepository>()),
  );

  // 4. Bloc
  getIt.registerLazySingleton<XxxBloc>(
    () => XxxBloc(getIt<XxxLoadUsecase>()),
  );
}
```

## Contoh dari Feature Theme

Lihat `lib/core/app_injections.dart` fungsi `setThemeDepedencies()`.

## Aturan

- Abstract type sebagai key untuk Datasource dan Repository
- Jangan registrasi duplikat
- `AppStatusBloc` sudah ada — tinggal `getIt<AppStatusBloc>()`
- `Dio` dan `SharedPreferences` sudah ada — tinggal `getIt<Dio>()` dan `getIt<SharedPreferences>()`
