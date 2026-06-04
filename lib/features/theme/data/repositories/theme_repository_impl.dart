import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/constants/app_constants.dart';
import 'package:flutter_clean_architecture/core/errors/data_failure/data_failure.dart';
import 'package:flutter_clean_architecture/core/errors/exception.dart';
import 'package:flutter_clean_architecture/core/errors/exception_handler.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:flutter_clean_architecture/features/theme/data/datasources/theme/theme_datasource.dart';
import 'package:flutter_clean_architecture/features/theme/domain/entities/theme/theme_config_entity/theme_config_entity.dart';
import 'package:flutter_clean_architecture/features/theme/domain/entities/theme/theme_request_entity/theme_request_entity.dart';
import 'package:flutter_clean_architecture/features/theme/domain/repositories/theme_repository.dart';

class ThemeRepositoryImpl with ExceptionHandler implements ThemeRepository {
  final ThemeDatasource themeDatasource;
  ThemeRepositoryImpl(this.themeDatasource);

  @override
  Future<Either<BaseFailure, ThemeConfigEntity>> config() async {
    try {
      final model = await themeDatasource.config();
      return Right(model.toEntity());
    } on DataException catch (e) {
      return Left(DataFailure.parsingError(e.message));
    }
  }

  @override
  Future<Either<BaseFailure, int>> loadTheme() async {
    try {
      final colorStr = await themeDatasource.loadTheme();
      final argb = int.parse(colorStr.replaceAll("#", "").trim(), radix: 16);
      return Right(argb);
    } catch (_) {
      return Right(int.parse(AppConstants.themeColor.substring(1), radix: 16));
    }
  }

  @override
  Future<Either<BaseFailure, bool>> changeTheme(String color) async {
    final result = await themeDatasource.changeTheme(color);
    if (result) return Right(result);
    return const Left(DataFailure.unknownError("Failed to change theme"));
  }
}
