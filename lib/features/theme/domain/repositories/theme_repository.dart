import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:flutter_clean_architecture/features/theme/domain/entities/theme/theme_config_entity/theme_config_entity.dart';

abstract class ThemeRepository {
  Future<Either<BaseFailure, ThemeConfigEntity>> config();
  Future<Either<BaseFailure, int>> loadTheme();
  Future<Either<BaseFailure, bool>> changeTheme(String color);
}
