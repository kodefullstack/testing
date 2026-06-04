import 'package:flutter/foundation.dart';
import 'package:flutter_clean_architecture/features/theme/domain/entities/theme/theme_config_entity/theme_config_entity.dart';

@immutable
class ThemeConfigModel {
  final String? title;
  final String? buttonChange;
  final String? others;

  const ThemeConfigModel({this.title, this.buttonChange, this.others});

  factory ThemeConfigModel.fromJson(Map<String, dynamic> json) {
    return ThemeConfigModel(title: json['title'] as String?, buttonChange: json['button_change'] as String?, others: json['others'] as String?);
  }

  ThemeConfigEntity toEntity() {
    return ThemeConfigEntity(title: title, buttonChange: buttonChange, others: others);
  }

  Map<String, dynamic> toJson() => {'title': title, 'button_change': buttonChange, 'others': others};
}
