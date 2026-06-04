import 'package:freezed_annotation/freezed_annotation.dart';

part 'page_with_parameters_event.freezed.dart';

@freezed
class PageWithParametersEvent with _$PageWithParametersEvent {
  const factory PageWithParametersEvent.initial() = _Started;
}
