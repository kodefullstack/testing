---
name: data_models
description: Aktivasi skill ini ketika user ingin membuat atau mengisi model di layer data. Gunakan ketika user menyebut "/data_models", "buat model", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Data Models

Skill ini mengisi model di layer data.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** entity di `lib/features/{feature}/domain/entities/` sebagai referensi field
2. **Tulis** model dengan `fromJson()` dan `toEntity()`

## Template Model

```dart
// lib/features/{feature}/data/models/{subfeature}/{subfeature}_{tujuan}_model/{subfeature}_{tujuan}_model.dart
import 'package:flutter_clean_architecture/features/{feature}/domain/entities/{subfeature}/{subfeature}_{tujuan}_entity/{subfeature}_{tujuan}_entity.dart';

class {SubfeatureTujuan}Model {
  final String fieldName;

  const {SubfeatureTujuan}Model({required this.fieldName});

  factory {SubfeatureTujuan}Model.fromJson(Map<String, dynamic> json) {
    return {SubfeatureTujuan}Model(
      fieldName: json['field_name'] as String? ?? '',
    );
  }

  {SubfeatureTujuan}Entity toEntity() {
    return {SubfeatureTujuan}Entity(fieldName: fieldName);
  }
}
```

## Aturan

- Model selalu punya `fromJson()` dan `toEntity()`
- Gunakan fallback key parsing untuk API yang tidak konsisten:
  ```dart
  fieldName: json['fieldName'] as String? ?? json['field_name'] as String? ?? '',
  ```
- Satu subfolder per model: `models/{subfeature}/{subfeature}_{tujuan}_model/`
- Model **tidak boleh** extend atau implement entity — hanya punya method `toEntity()`
- Tipe nullable di JSON harus di-handle dengan default value (`?? ''`, `?? 0`, `?? false`)
