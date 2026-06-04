import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:flutter_clean_architecture/core/usecases/base_usecase.dart';
import 'package:flutter_clean_architecture/features/global/presentation/blocs/appstatus/appstatus_bloc.dart';
import 'package:flutter_clean_architecture/features/theme/domain/entities/theme/theme_config_entity/theme_config_entity.dart';
import 'package:flutter_clean_architecture/features/theme/domain/repositories/theme_repository.dart';

class ThemeConfigUsecase extends BaseUsecase {
  ThemeRepository themeRepository;
  ThemeConfigUsecase(AppStatusBloc appStatusBloc, this.themeRepository) : super(appStatusBloc);

  Future<Either<BaseFailure, ThemeConfigEntity>> call() async {
    return callRepo(() => themeRepository.config(), showLoading: false);
  }
}
