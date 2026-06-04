import 'package:freezed_annotation/freezed_annotation.dart';

part 'page_with_parameters_state.freezed.dart';

@freezed
class PageWithParametersState with _$PageWithParametersState {
  const factory PageWithParametersState.initial() = PageWithParametersInitial;
}
