// Template: Injection Snippet
// Tambahkan fungsi ini di lib/core/app_injections.dart
// Ganti: {feature}, {subfeature}, {Subfeature}, {SubfeatureAksi}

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
