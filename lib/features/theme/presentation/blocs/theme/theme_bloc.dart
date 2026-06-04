import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/theme/domain/entities/theme/theme_config_entity/theme_config_entity.dart';
import 'package:flutter_clean_architecture/features/theme/domain/usecases/theme/theme_change_usecase.dart';
import 'package:flutter_clean_architecture/features/theme/domain/usecases/theme/theme_config_usecase.dart';
import 'package:flutter_clean_architecture/features/theme/domain/usecases/theme/theme_load_usecase.dart';
import 'package:flutter_clean_architecture/features/theme/presentation/blocs/theme/theme_event.dart';
import 'package:flutter_clean_architecture/features/theme/presentation/blocs/theme/theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  final ThemeConfigUsecase _themeConfigUsecase;
  final ThemeLoadUsecase _themeLoadUsecase;
  final ThemeChangeUsecase _themeChangeUsecase;

  ThemeBloc(this._themeConfigUsecase, this._themeLoadUsecase, this._themeChangeUsecase) : super(const ThemeState.initial()) {
    on<ThemeEvent>((event, emit) async {
      await event.when(
        loadConfig: () async {
          await loadConfig(emit);
        },
        changeToNewTheme: () async {
          state.whenOrNull(
            configured: (config, themeData, harmonyColors, subState) {
              if (subState == ThemeConfigured.currentTheme) {
                var primaryColor = themeData.primaryColor;
                var harmonyColors = _generateHarmonyColors(primaryColor);
                emit(ThemeState.configured(config: config, themeData: themeData, harmonyColors: harmonyColors, configured: ThemeConfigured.newTheme));
              }
            },
          );
        },
        changeTheme: (color, harmonyColors) async {
          await changeTheme(emit, color, harmonyColors);
        },
      );
    });
  }

  Future<void> loadConfig(Emitter<ThemeState> emit) async {
    emit(const ThemeState.loading());

    final result = await _themeConfigUsecase();
    await result.fold(
      (_) async {
        emit(const ThemeState.error('Failed to load theme configuration'));
      },
      (config) async {
        await loadTheme(emit, config);
      },
    );
  }

  Future<void> changeTheme(Emitter<ThemeState> emit, Color color, List<Color> harmonyColors) async {
    final colorStr = _colorToRadix(color);
    final changeResult = await _themeChangeUsecase(colorStr);
    changeResult.fold(
      (failure) {
        emit(ThemeState.error(failure.message));
      },
      (_) {
        state.whenOrNull(
          configured: (config, themeData, _, subState) {
            final harmonyColors = _generateHarmonyColors(color);
            emit(
              ThemeState.configured(
                config: config,
                themeData: _getTheme(color, harmonyColors),
                harmonyColors: harmonyColors,
                configured: ThemeConfigured.newTheme,
              ),
            );
          },
        );
      },
    );
  }

  Future<void> loadTheme(Emitter<ThemeState> emit, ThemeConfigEntity config) async {
    final result = await _themeLoadUsecase();
    result.fold(
      (_) {
        final harmonyColors = _generateHarmonyColors(Colors.black);
        emit(
          ThemeState.configured(
            config: config,
            themeData: _getTheme(Colors.black, harmonyColors),
            harmonyColors: harmonyColors,
            configured: ThemeConfigured.currentTheme,
          ),
        );
      },
      (colorInt) {
        final color = Color.fromARGB((colorInt >> 24) & 0xFF, (colorInt >> 16) & 0xFF, (colorInt >> 8) & 0xFF, colorInt & 0xFF);
        final harmonyColors = _generateHarmonyColors(color);
        emit(
          ThemeState.configured(
            config: config,
            themeData: _getTheme(color, harmonyColors),
            harmonyColors: harmonyColors,
            configured: ThemeConfigured.currentTheme,
          ),
        );
      },
    );
  }

  String _colorToRadix(Color color) {
    int colorValue = color.toARGB32(); // Hasil: 4295094261 (nilai integer)

    // Untuk mendapatkan representasi string hex-nya:
    String hexString = '0x${colorValue.toRadixString(16).toUpperCase()}';
    return hexString;
  }

  List<Color> _generateHarmonyColors(Color color) {
    final hsl = HSLColor.fromColor(color);
    return [
      HSLColor.fromAHSL(1.0, (hsl.hue - 60) % 360, hsl.saturation, hsl.lightness).toColor(),
      HSLColor.fromAHSL(1.0, (hsl.hue - 30) % 360, hsl.saturation, hsl.lightness).toColor(),
      color,
      HSLColor.fromAHSL(1.0, (hsl.hue + 30) % 360, hsl.saturation, hsl.lightness).toColor(),
      HSLColor.fromAHSL(1.0, (hsl.hue + 60) % 360, hsl.saturation, hsl.lightness).toColor(),
    ];
  }

  ThemeData _getTheme(Color color, List<Color> harmonyColors) {
    final secondary = harmonyColors.length > 1 ? harmonyColors[1] : color;
    final tertiary = harmonyColors.length > 3 ? harmonyColors[3] : color;

    return ThemeData(
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {TargetPlatform.android: FadeForwardsPageTransitionsBuilder(), TargetPlatform.iOS: CupertinoPageTransitionsBuilder()},
      ),
      primaryColor: color, // warna utama
      colorScheme: ColorScheme.fromSeed(seedColor: color, secondary: secondary, tertiary: tertiary),
      appBarTheme: AppBarTheme(
        backgroundColor: color, // AppBar
        foregroundColor: Colors.white, // teks / icon
      ),
      checkboxTheme: CheckboxThemeData(checkColor: WidgetStatePropertyAll(color), fillColor: const WidgetStatePropertyAll(Colors.white)),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          disabledBackgroundColor: color.withValues(alpha: 0.5),
          disabledForegroundColor: Colors.white70,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(backgroundColor: secondary, foregroundColor: Colors.white),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: tertiary),
      inputDecorationTheme: InputDecorationTheme(
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: tertiary, width: 2),
          borderRadius: BorderRadius.circular(8),
        ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
      tabBarTheme: TabBarThemeData(indicatorColor: tertiary, labelColor: color, unselectedLabelColor: Colors.grey),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStatePropertyAll(secondary),
        trackColor: WidgetStatePropertyAll(secondary.withValues(alpha: 0.3)),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.fixed, // ← INI yang bikin background jalan
        selectedItemColor: secondary,
        unselectedItemColor: tertiary,
        elevation: 5,
      ),
    );
  }
}
