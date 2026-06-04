import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_clean_architecture/core/constants/app_constants.dart';
import 'package:flutter_clean_architecture/core/constants/error_constants.dart';
import 'package:flutter_clean_architecture/core/constants/storage_constants.dart';
import 'package:flutter_clean_architecture/core/errors/exception.dart';
import 'package:flutter_clean_architecture/core/errors/exception_throw.dart';

import 'package:flutter_clean_architecture/features/theme/data/datasources/theme/theme_datasource.dart';
import 'package:flutter_clean_architecture/features/theme/data/models/theme/theme_config_model/theme_config_model.dart';
import 'package:flutter_clean_architecture/features/theme/data/models/theme/theme_request_model/theme_request_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeDatasourceImpl with ExceptionThrow implements ThemeDatasource {
  final Dio dio;
  @override
  final SharedPreferences prefs;
  ThemeDatasourceImpl(this.dio, this.prefs);

  @override
  Future<ThemeConfigModel> config() async {
    try {
      var json = prefs.getString(StorageConstants.keyThemePageConfig);
      if (json == null || json.isEmpty) {
        return ThemeConfigModel.fromJson(const {"title": "Theme", "button_change": "Change Theme", "others": "Others Information"});
      }

      var jsonObj = jsonDecode(json);
      return ThemeConfigModel.fromJson(jsonObj);
    } on TypeError catch (_) {
      throw DataException(ErrorConstants.dataExceptionParsingError);
    } catch (e) {
      throw DataException(ErrorConstants.dataExceptionUnknown, e.toString());
    }
  }

  @override
  Future<String> loadTheme() async {
    final themeColor = prefs.getString(StorageConstants.keyThemeColor);
    if (themeColor != null) {
      return themeColor.replaceFirst("0x", "#");
    }

    return AppConstants.themeColor;
  }

  @override
  Future<bool> changeTheme(String color) async {
    return await prefs.setString(StorageConstants.keyThemeColor, color);
  }

  @override
  Future<String> exampleRequest() async {
    return await callApi(() async => dio.post(''), (onSuccess) {});
  }
}
