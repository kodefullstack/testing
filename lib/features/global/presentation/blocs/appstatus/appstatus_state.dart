import 'package:freezed_annotation/freezed_annotation.dart';
part 'appstatus_state.freezed.dart';

@freezed
abstract class AppStatusState with _$AppStatusState {
  const factory AppStatusState.initial() = _Initial;
  const factory AppStatusState.loading(String message) = _Loading;
  const factory AppStatusState.message(String message) = _Message;
}
