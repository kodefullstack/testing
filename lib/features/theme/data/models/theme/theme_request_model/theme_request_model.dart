import 'package:flutter_clean_architecture/features/theme/domain/entities/theme/theme_request_entity/theme_request_entity.dart';

class ThemeRequestModel {
  final String datetime;
  final String timezone;

  const ThemeRequestModel({required this.datetime, required this.timezone});

  factory ThemeRequestModel.fromJson(Map<String, dynamic> json) {
    return ThemeRequestModel(
      datetime: json['dateTime'] as String? ?? json['datetime'] as String? ?? '',
      timezone: json['timeZone'] as String? ?? json['timezone'] as String? ?? '',
    );
  }

  ThemeRequestEntity toEntity() {
    return ThemeRequestEntity(datetime: datetime, timezone: timezone);
  }
}
