import 'package:dartz/dartz.dart';
import 'package:flutter_clean_architecture/core/errors/failure.dart';
import 'package:flutter_clean_architecture/features/global/presentation/blocs/appstatus/appstatus_bloc.dart';
import 'package:flutter_clean_architecture/features/global/presentation/blocs/appstatus/appstatus_event.dart';

/// Base usecase yang otomatis integrate dengan AppStatusBloc
///
/// Usage:
/// ```dart
/// class MyUsecaseImpl extends BaseUsecase implements MyUsecase {
///   MyUsecaseImpl(AppStatusBloc appStatusBloc) : super(appStatusBloc);
///
///   @override
///   Future<Either<BaseFailure, T>> myMethod() async {
///     return call(() async => repository.doSomething());
///   }
/// }
/// ```
abstract class BaseUsecase {
  final AppStatusBloc appStatusBloc;

  BaseUsecase(this.appStatusBloc);

  /// Wrap usecase call dengan automatic loading & message handling
  ///
  /// - Akan emit loading event saat mulai
  /// - Akan emit message event saat ada failure
  /// - Return Either<BaseFailure, T> yang sudah di-handle
  Future<Either<BaseFailure, T>> callRepo<T>(
    Future<Either<BaseFailure, T>> Function() usecaseCall, {
    String loadingMessage = 'Mohon tunggu...',
    bool showLoading = true,
  }) async {
    try {
      if (showLoading) {
        appStatusBloc.add(AppStatusEvent.loading(loadingMessage));
      }

      final result = await usecaseCall();

      return result.fold(
        (failure) {
          appStatusBloc.add(AppStatusEvent.message(failure.message));
          return Left<BaseFailure, T>(failure);
        },
        (data) {
          if (showLoading) {
            appStatusBloc.add(const AppStatusEvent.initialize());
          }
          return Right<BaseFailure, T>(data);
        },
      );
    } catch (e) {
      appStatusBloc.add(AppStatusEvent.message(e.toString()));
      return Left(BaseHttpFailure(e.toString()));
    }
  }
}
