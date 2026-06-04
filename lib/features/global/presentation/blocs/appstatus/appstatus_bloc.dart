import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/global/presentation/blocs/appstatus/appstatus_event.dart';
import 'package:flutter_clean_architecture/features/global/presentation/blocs/appstatus/appstatus_state.dart';

class AppStatusBloc extends Bloc<AppStatusEvent, AppStatusState> {
  AppStatusBloc() : super(const AppStatusState.initial()) {
    on<AppStatusEvent>((event, emit) {
      event.map(
        initialize: (value) {
          emit(const AppStatusState.initial());
        },
        loading: (e) => emit(AppStatusState.loading(e.message)),
        message: (e) => emit(AppStatusState.message(e.message)),
      );
    });
  }
}
