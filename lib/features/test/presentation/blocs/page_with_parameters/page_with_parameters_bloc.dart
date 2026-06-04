import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/test/presentation/blocs/page_with_parameters/page_with_parameters_event.dart';
import 'package:flutter_clean_architecture/features/test/presentation/blocs/page_with_parameters/page_with_parameters_state.dart';

class PageWithParametersBloc
    extends Bloc<PageWithParametersEvent, PageWithParametersState> {
  PageWithParametersBloc() : super(const PageWithParametersState.initial()) {
    on<PageWithParametersEvent>((event, emit) {});
  }
}
