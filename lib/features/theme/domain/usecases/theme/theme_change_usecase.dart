import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:flutter_clean_architecture/core/usecases/base_usecase.dart';
import 'package:flutter_clean_architecture/features/global/presentation/blocs/appstatus/appstatus_bloc.dart';
import 'package:flutter_clean_architecture/features/theme/domain/repositories/theme_repository.dart';

class ThemeChangeUsecase extends BaseUsecase {
  ThemeRepository themeRepository;
  ThemeChangeUsecase(AppStatusBloc appStatusBloc, this.themeRepository) : super(appStatusBloc);

  Future<Either<BaseFailure, bool>> call(String color) async {
    return await callRepo(() async => await themeRepository.changeTheme(color));
  }
}
