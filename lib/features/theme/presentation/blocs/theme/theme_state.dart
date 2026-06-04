import 'package:flutter/material.dart';
import 'package:flutter_clean_architecture/features/theme/domain/entities/theme/theme_config_entity/theme_config_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'theme_state.freezed.dart';

@freezed
class ThemeState with _$ThemeState {
  const factory ThemeState.initial() = _ThemeInitial;
  const factory ThemeState.loading() = _ThemeLoading;
  const factory ThemeState.configured({
    required ThemeConfigEntity config,
    required ThemeData themeData,
    required List<Color> harmonyColors,
    @Default(ThemeConfigured.currentTheme) ThemeConfigured configured,
  }) = _ThemeConfigured;
  const factory ThemeState.error(String message) = _ThemeError;
}

enum ThemeConfigured { newTheme, currentTheme }
