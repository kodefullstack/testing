---
name: scaffold
description: Aktivasi skill ini ketika user ingin membuat struktur folder dan file kosong untuk feature baru. Gunakan ketika user menyebut "/scaffold", "buat struktur", "buat folder", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Scaffold

Skill ini membuat struktur folder dan file kosong untuk feature baru mengikuti pola clean architecture proyek ini.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Contoh: `auth.login`, `product.detail`.

Jika input tidak ada atau formatnya salah (tidak ada titik, menggunakan koma/spasi), **tolak dan minta ulang**:

> Silakan berikan nama feature dan subfeature dengan format: `{feature}.{subfeature}`
> Contoh: `auth.login`, `auth.register`, `product.detail`

## Langkah Eksekusi

1. Parse input: `{feature}` = bagian sebelum titik, `{subfeature}` = bagian setelah titik
2. Tentukan daftar model, entity, dan usecase yang dibutuhkan berdasarkan konteks feature
3. Jalankan shell script dari `scripts/scaffold.py` atau jalankan perintah bash langsung
4. Verifikasi semua file dan folder terbuat dengan benar

## Aturan Penamaan

- Folder: `snake_case`
- File dart: `{subfeature}_` + suffix (contoh: `login_bloc.dart`)
- Model: `{subfeature}_{tujuan}_model` (contoh: `login_response_model`)
- Entity: `{subfeature}_{tujuan}_entity` (contoh: `login_response_entity`)
- Usecase: `{subfeature}_{aksi}_usecase` (contoh: `login_submit_usecase`)

## Struktur yang Dibuat

```
lib/features/{feature}/
├── data/
│   ├── datasources/{subfeature}/
│   │   ├── {subfeature}_datasource.dart
│   │   └── {subfeature}_datasource_impl.dart
│   ├── models/{subfeature}/
│   │   └── {subfeature}_{tujuan}_model/
│   │       └── {subfeature}_{tujuan}_model.dart
│   └── repositories/
│       └── {subfeature}_repository_impl.dart
├── domain/
│   ├── entities/{subfeature}/
│   │   └── {subfeature}_{tujuan}_entity/
│   │       └── {subfeature}_{tujuan}_entity.dart
│   ├── repositories/
│   │   └── {subfeature}_repository.dart
│   └── usecases/{subfeature}/
│       └── {subfeature}_{aksi}_usecase.dart
└── presentation/
    ├── blocs/{subfeature}/
    │   ├── {subfeature}_bloc.dart
    │   ├── {subfeature}_event.dart
    │   └── {subfeature}_state.dart
    └── pages/{subfeature}/
        └── {subfeature}_page.dart
```

## Penting

- **Jangan isi konten file** — hanya buat file kosong
- Satu subfolder per model dan per entity
- `repositories/` langsung tanpa subfolder subfeature
- Setelah selesai, informasikan ke user untuk lanjut ke `/domain_entities` → `/domain_repositories` → `/domain_usecases` → `/data_models` → `/data_datasources` → `/data_repositories` → `/presentation_blocs` → `/presentation_pages` → `/injector`

## Referensi

Lihat `references/scaffold_guide.md` untuk panduan lengkap dan `scripts/scaffold.py` untuk otomatisasi.
