import 'package:dio/dio.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_clean_architecture/core/config/env.dart';
import 'package:flutter_clean_architecture/core/constants/api_constants.dart';
import 'package:flutter_clean_architecture/features/global/presentation/blocs/appstatus/appstatus_bloc.dart';
import 'package:flutter_clean_architecture/features/test/presentation/blocs/page_with_parameters/page_with_parameters_bloc.dart';
import 'package:flutter_clean_architecture/features/theme/data/datasources/theme/theme_datasource.dart';
import 'package:flutter_clean_architecture/features/theme/data/datasources/theme/theme_datasource_impl.dart';
import 'package:flutter_clean_architecture/features/theme/data/repositories/theme_repository_impl.dart';
import 'package:flutter_clean_architecture/features/theme/domain/repositories/theme_repository.dart';
import 'package:flutter_clean_architecture/features/theme/domain/usecases/theme/theme_change_usecase.dart';
import 'package:flutter_clean_architecture/features/theme/domain/usecases/theme/theme_config_usecase.dart';
import 'package:flutter_clean_architecture/features/theme/domain/usecases/theme/theme_load_usecase.dart';
import 'package:flutter_clean_architecture/features/theme/presentation/blocs/theme/theme_bloc.dart';
import 'package:flutter_clean_architecture/firebase_options.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
//import 'package:sqflite_common_ffi/sqflite_ffi.dart';

Future<GetIt> getDependencies(ConfigEnv config) async {
  final getIt = GetIt.instance;
  final prefs = await SharedPreferences.getInstance();

  await Firebase.initializeApp(name: "ca", options: DefaultFirebaseOptions.currentPlatform);

  //final database = await AppDatabase.database;
  //getIt.registerSingleton<Database>(database);

  getIt.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 20),
        sendTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
      ),
    ),
  );

  getIt.registerSingleton<SharedPreferences>(prefs);

  // example injections
  setAppStatusDepedencies(config, getIt);
  setThemeDepedencies(config, getIt);
  setSomeOtherDepedencies(config, getIt);

  return getIt;
}

setAppStatusDepedencies(ConfigEnv config, GetIt getIt) async {
  getIt.registerLazySingleton<AppStatusBloc>(() => AppStatusBloc());
}

setThemeDepedencies(ConfigEnv config, GetIt getIt) async {
  getIt.registerLazySingleton<ThemeDatasource>(() => ThemeDatasourceImpl(getIt<Dio>(), getIt<SharedPreferences>()));

  getIt.registerLazySingleton<ThemeRepository>(() => ThemeRepositoryImpl(getIt<ThemeDatasource>()));

  getIt.registerLazySingleton<ThemeConfigUsecase>(() => ThemeConfigUsecase(getIt<AppStatusBloc>(), getIt<ThemeRepository>()));

  getIt.registerLazySingleton<ThemeLoadUsecase>(() => ThemeLoadUsecase(getIt<AppStatusBloc>(), getIt<ThemeRepository>()));

  getIt.registerLazySingleton<ThemeChangeUsecase>(() => ThemeChangeUsecase(getIt<AppStatusBloc>(), getIt<ThemeRepository>()));

  getIt.registerLazySingleton<ThemeBloc>(() => ThemeBloc(getIt<ThemeConfigUsecase>(), getIt<ThemeLoadUsecase>(), getIt<ThemeChangeUsecase>()));
}

setPageWithParameter(ConfigEnv config, GetIt getIt) async {
  getIt.registerLazySingleton<PageWithParametersBloc>(() => PageWithParametersBloc());
}

setSomeOtherDepedencies(ConfigEnv config, GetIt getIt) async {
  // register other dependencies here
}
