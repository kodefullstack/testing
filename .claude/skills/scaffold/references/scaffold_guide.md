# Scaffold Guide

Panduan membuat struktur folder dan file kosong untuk feature baru.

## Aturan Struktur

- `repositories/` dan `domain/repositories/` langsung tanpa subfolder subfeature
- Model dan entity masing-masing punya subfolder sendiri
- File dart dibuat kosong — konten diisi oleh agent/skill lain

## Contoh Nyata: `theme.theme`

```
lib/features/theme/
├── data/
│   ├── datasources/theme/
│   │   ├── theme_datasource.dart
│   │   └── theme_datasource_impl.dart
│   ├── models/theme/
│   │   ├── theme_config_model/theme_config_model.dart
│   │   └── theme_request_model/theme_request_model.dart
│   └── repositories/theme_repository_impl.dart
├── domain/
│   ├── entities/theme/
│   │   ├── theme_config_entity/theme_config_entity.dart
│   │   └── theme_request_entity/theme_request_entity.dart
│   ├── repositories/theme_repository.dart
│   └── usecases/theme/
│       ├── theme_config_usecase.dart
│       ├── theme_load_usecase.dart
│       ├── theme_change_usecase.dart
│       └── theme_current_time_usecase.dart
└── presentation/
    ├── blocs/theme/
    │   ├── theme_bloc.dart
    │   ├── theme_event.dart
    │   └── theme_state.dart
    └── pages/theme/
        └── theme_page.dart
```

## Urutan Setelah Scaffold

1. `/domain` — isi entity, repository abstract, usecase
2. `/data` — isi datasource, model, repository impl
3. `/presentation` — isi event, state, bloc, page
4. `/injector` — daftarkan ke GetIt
5. `/route` — daftarkan route
6. `/test` — buat unit test
