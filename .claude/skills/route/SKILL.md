---
name: route
description: Aktivasi skill ini ketika user ingin mendaftarkan route baru ke app_routes.dart dan route_constants.dart. Gunakan ketika user menyebut "/route", "daftarkan route", "tambah route", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Route

Skill ini memodifikasi 2 file routing: `lib/core/constants/route_constants.dart` dan `lib/core/app_routes.dart`.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** `lib/core/constants/route_constants.dart` untuk lihat konstanta yang ada
2. **Baca** `lib/core/app_routes.dart` untuk lihat pattern switch case yang ada
3. **Tambahkan** konstanta baru di `route_constants.dart`
4. **Tambahkan** case baru di `app_routes.dart` dengan import yang tepat

## Template `route_constants.dart`

```dart
// Tambahkan di dalam class RouteConstants:
static const String {subfeature} = '/{subfeature}';

// Jika ada potensi konflik nama dengan subfeature lain:
static const String {feature}{Subfeature} = '/{feature}-{subfeature}';
```

## Template `app_routes.dart` — Tanpa Parameter

```dart
case RouteConstants.{subfeature}:
  return MaterialPageRoute(
    builder: (context) => BlocProvider(
      create: (context) => getIt<{Subfeature}Bloc>(),
      child: const {Subfeature}Page(),
    ),
  );
```

## Template `app_routes.dart` — Dengan Parameter

```dart
case RouteConstants.{subfeature}:
  final args = settings.arguments as Map<String, dynamic>;
  return MaterialPageRoute(
    builder: (context) => BlocProvider(
      create: (context) => getIt<{Subfeature}Bloc>(),
      child: {Subfeature}Page(parameter: args),
    ),
  );
```

## Import yang Dibutuhkan di `app_routes.dart`

```dart
import 'package:flutter_clean_architecture/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_bloc.dart';
import 'package:flutter_clean_architecture/features/{feature}/presentation/pages/{subfeature}/{subfeature}_page.dart';
```

## Aturan

- `default: return null` harus tetap ada di akhir switch — jangan hapus
- Tambahkan case **sebelum** `default:`
- Konstanta route format: `'/{subfeature}'` (lowercase, snake_case dengan tanda `-` bukan `_` untuk URL)
- Parameter dari `settings.arguments` — cast ke tipe yang sesuai

## Referensi

Lihat `references/route_guide.md` untuk panduan lengkap dan contoh dari feature `theme`.
