import 'package:freezed_annotation/freezed_annotation.dart';
part 'appstatus_event.freezed.dart';

@freezed
class AppStatusEvent with _$AppStatusEvent {
  const factory AppStatusEvent.initialize() = _Initialize;
  const factory AppStatusEvent.loading(String message) = _Loading;
  const factory AppStatusEvent.message(String message) = _Message;
}
