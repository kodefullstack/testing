import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'theme_event.freezed.dart';

@freezed
class ThemeEvent with _$ThemeEvent {
  const factory ThemeEvent.loadConfig() = _LoadConfig;
  const factory ThemeEvent.changeTheme(Color color, List<Color> harmonyColors) = _ChangeTheme;
  const factory ThemeEvent.changeToNewTheme() = _ChangeToNewTheme;
}
