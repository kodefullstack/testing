import 'package:flutter/foundation.dart';

@immutable
class ThemeConfigEntity {
  final String? title;
  final String? buttonChange;
  final String? others;

  const ThemeConfigEntity({this.title, this.buttonChange, this.others});
  ThemeConfigEntity copyWith({String? title, String? buttonChange, String? others}) {
    return ThemeConfigEntity(title: title ?? this.title, buttonChange: buttonChange ?? this.buttonChange, others: others ?? this.others);
  }
}
