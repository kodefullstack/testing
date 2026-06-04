import 'package:flutter_clean_architecture/features/theme/data/models/theme/theme_config_model/theme_config_model.dart';

abstract class ThemeDatasource {
  Future<ThemeConfigModel> config();
  Future<String> loadTheme();
  Future<bool> changeTheme(String color);
  Future<String> exampleRequest();
}
