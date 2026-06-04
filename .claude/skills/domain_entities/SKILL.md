---
name: domain_entities
description: Aktivasi skill ini ketika user ingin membuat atau mengisi entity di layer domain. Gunakan ketika user menyebut "/domain_entities", "buat entity", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Domain Entities

Skill ini mengisi entity di layer domain.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** struktur folder di `lib/features/{feature}/domain/entities/`
2. **Tentukan** field berdasarkan konteks feature/subfeature
3. **Tulis** entity class

## Template Entity

```dart
// lib/features/{feature}/domain/entities/{subfeature}/{subfeature}_{tujuan}_entity/{subfeature}_{tujuan}_entity.dart
class {SubfeatureTujuan}Entity {
  final String fieldName;

  const {SubfeatureTujuan}Entity({required this.fieldName});
}
```

## Aturan

- Entity **tidak boleh** import dari `data` layer
- Entity **tidak boleh** import dari `presentation` layer
- Entity hanya boleh import dari `core` dan sesama `domain`
- Entity adalah plain Dart class — tidak ada annotation, tidak ada generated code
- Satu subfolder per entity: `entities/{subfeature}/{subfeature}_{tujuan}_entity/`
- Field menggunakan tipe Dart murni (String, int, bool, List, dll) — bukan tipe dari library eksternal
