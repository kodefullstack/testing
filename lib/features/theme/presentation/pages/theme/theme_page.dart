import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/theme/presentation/blocs/theme/theme_bloc.dart';
import 'package:flutter_clean_architecture/features/theme/presentation/blocs/theme/theme_event.dart';
import 'package:flutter_clean_architecture/features/theme/presentation/blocs/theme/theme_state.dart';
import 'package:flutter_clean_architecture/l10n/app_localizations.dart';

class ThemePage extends StatefulWidget {
  const ThemePage({super.key});

  @override
  State<ThemePage> createState() => _ThemePageState();
}

class _ThemePageState extends State<ThemePage> {
  AppLocalizations? _local;
  double _red = 128;
  double _green = 128;
  double _blue = 128;

  @override
  void initState() {
    context.read<ThemeBloc>().add(const ThemeEvent.loadConfig());
    super.initState();
  }

  @override
  void didChangeDependencies() {
    _local = AppLocalizations.of(context);
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeBloc, ThemeState>(
      builder: (context, state) {
        state.whenOrNull(
          configured: (config, themeData, harmonyColors, subState) {
            if (subState == ThemeConfigured.currentTheme) {
              var primaryColor = themeData.primaryColor;
              _red = (primaryColor.r * 255).roundToDouble();
              _green = (primaryColor.g * 255).roundToDouble();
              _blue = (primaryColor.b * 255).roundToDouble();

              context.read<ThemeBloc>().add(const ThemeEvent.changeToNewTheme());
            }
          },
        );

        return Scaffold(
          appBar: AppBar(title: Text(_local?.theme_title ?? 'Theme Customization')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Preview Container
                Container(
                  height: 100,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, _red.round(), _green.round(), _blue.round()),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Text(
                      "RGB(${_red.round()}, ${_green.round()}, ${_blue.round()})",
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                // Color Harmony Section
                _buildColorHarmony(state),
                const SizedBox(height: 8),

                // Red Slider
                _buildSlider(
                  label: _local?.theme_slider_red ?? 'Red',
                  value: _red,
                  activeColor: Colors.red,
                  onChanged: (value) => setState(() => _red = value),
                ),

                // Green Slider
                _buildSlider(
                  label: _local?.theme_slider_green ?? 'Green',
                  value: _green,
                  activeColor: Colors.green,
                  onChanged: (value) => setState(() => _green = value),
                ),

                // Blue Slider
                _buildSlider(
                  label: _local?.theme_slider_blue ?? 'Blue',
                  value: _blue,
                  activeColor: Colors.blue,
                  onChanged: (value) => setState(() => _blue = value),
                ),

                // Apply Theme Button
                Container(
                  margin: const EdgeInsets.only(top: 4),
                  width: double.infinity,
                  height: kToolbarHeight,
                  child: ElevatedButton(
                    onPressed: () {
                      final color = Color.fromARGB(255, _red.round(), _green.round(), _blue.round());
                      final hsl = HSLColor.fromColor(color);
                      final harmonyColors = [
                        HSLColor.fromAHSL(1.0, (hsl.hue - 60) % 360, hsl.saturation, hsl.lightness).toColor(),
                        HSLColor.fromAHSL(1.0, (hsl.hue - 30) % 360, hsl.saturation, hsl.lightness).toColor(),
                        color,
                        HSLColor.fromAHSL(1.0, (hsl.hue + 30) % 360, hsl.saturation, hsl.lightness).toColor(),
                        HSLColor.fromAHSL(1.0, (hsl.hue + 60) % 360, hsl.saturation, hsl.lightness).toColor(),
                      ];
                      context.read<ThemeBloc>().add(ThemeEvent.changeTheme(color, harmonyColors));
                    },
                    child: Text(AppLocalizations.of(context)!.theme_button_change),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSlider({required String label, required double value, required Color activeColor, required ValueChanged<double> onChanged}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          ListTile(
            minLeadingWidth: 50,
            leading: Text(label, style: Theme.of(context).textTheme.titleMedium),
            title: Slider(value: value, min: 0, max: 255, activeColor: activeColor, onChanged: onChanged),
            trailing: Text('${value.round()}', textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }

  Widget _buildColorHarmony(ThemeState state) {
    final color = Color.fromARGB(255, _red.round(), _green.round(), _blue.round());
    final hsl = HSLColor.fromColor(color);
    final harmonyColors = [
      HSLColor.fromAHSL(1.0, (hsl.hue - 60) % 360, hsl.saturation, hsl.lightness).toColor(),
      HSLColor.fromAHSL(1.0, (hsl.hue - 30) % 360, hsl.saturation, hsl.lightness).toColor(),
      color,
      HSLColor.fromAHSL(1.0, (hsl.hue + 30) % 360, hsl.saturation, hsl.lightness).toColor(),
      HSLColor.fromAHSL(1.0, (hsl.hue + 60) % 360, hsl.saturation, hsl.lightness).toColor(),
    ];

    if (harmonyColors.isEmpty) return const SizedBox.shrink();

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 8, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(_local?.theme_color_harmony ?? 'Color Harmony', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: List.generate(harmonyColors.length, (index) {
              final color = harmonyColors[index];
              final isBase = index == 2;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(8),
                      border: isBase ? Border.all(color: Colors.white, width: 2) : null,
                      boxShadow: isBase ? [BoxShadow(color: Colors.black.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 2))] : null,
                    ),
                    child: isBase
                        ? Center(
                            child: Text(
                              _local?.theme_color_base ?? 'Base',
                              style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(height: 4),
                  Text(_colorToHex(color), style: const TextStyle(color: Colors.white, fontSize: 10)),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }

  String _colorToHex(Color color) {
    final r = (color.r * 255).round() & 0xff;
    final g = (color.g * 255).round() & 0xff;
    final b = (color.b * 255).round() & 0xff;
    return '#${r.toRadixString(16).padLeft(2, '0').toUpperCase()}${g.toRadixString(16).padLeft(2, '0').toUpperCase()}${b.toRadixString(16).padLeft(2, '0').toUpperCase()}';
  }
}
