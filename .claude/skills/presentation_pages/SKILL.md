---
name: presentation_pages
description: Aktivasi skill ini ketika user ingin membuat atau mengisi page/widget di layer presentation. Gunakan ketika user menyebut "/presentation_pages", "buat page", "buat halaman", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Presentation Pages

Skill ini mengisi page widget di layer presentation.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** bloc di `lib/features/{feature}/presentation/blocs/{subfeature}/` untuk tahu event dan state
2. **Baca** entity di `lib/features/{feature}/domain/entities/` untuk tahu data yang ditampilkan
3. **Baca** file ARB existing di `lib/l10n/` untuk tahu keys yang sudah ada
4. **Tambahkan** keys l10n baru ke `lib/l10n/app_id.arb` (Indonesia) dan `lib/l10n/app_en.arb` (English)
5. **Tulis** page widget dengan l10n

## Template Page

```dart
// lib/features/{feature}/presentation/pages/{subfeature}/{subfeature}_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_bloc.dart';
import 'package:flutter_clean_architecture/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_state.dart';
import 'package:flutter_clean_architecture/l10n/app_localizations.dart';

class {Subfeature}Page extends StatelessWidget {
  const {Subfeature}Page({super.key});

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context);
    
    return BlocBuilder<{Subfeature}Bloc, {Subfeature}State>(
      builder: (context, state) {
        return state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
          error: (message) => Scaffold(
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  Text(message, textAlign: TextAlign.center),
                  ElevatedButton(
                    onPressed: () => context.read<{Subfeature}Bloc>().add(const {Subfeature}Event.eventName()),
                    child: Text(local?.common_retry ?? 'Retry'),
                  ),
                ],
              ),
            ),
          ),
          loaded: (data) => Scaffold(
            appBar: AppBar(title: Text(local?.{subfeature}_title ?? '{Subfeature}')),
            body: const SizedBox.shrink(),
          ),
        );
      },
    );
  }
}
```

## Aturan L10n (WAJIB)

- **Semua string yang ditampilkan ke user WAJIB menggunakan l10n**
- **Minimal 2 bahasa**: Indonesia (`app_id.arb`) dan English (`app_en.arb`)
- Import `package:flutter_clean_architecture/l10n/app_localizations.dart`
- Akses via `AppLocalizations.of(context)` atau simpan ke variabel `local`
- Gunakan null-safe dengan fallback: `local?.key ?? 'Fallback'`
- Naming convention untuk keys: `{subfeature}_{context}` (contoh: `theme_title`, `theme_button_change`)

### Contoh Keys ARB

**lib/l10n/app_id.arb:**
```json
{
  "{subfeature}_title": "Judul Halaman",
  "{subfeature}_button_save": "Simpan",
  "{subfeature}_error_message": "Terjadi kesalahan",
  "common_retry": "Coba Lagi",
  "common_cancel": "Batal",
  "common_save": "Simpan"
}
```

**lib/l10n/app_en.arb:**
```json
{
  "{subfeature}_title": "Page Title",
  "{subfeature}_button_save": "Save",
  "{subfeature}_error_message": "An error occurred",
  "common_retry": "Retry",
  "common_cancel": "Cancel",
  "common_save": "Save"
}
```

### Contoh Implementasi (theme_page.dart)

```dart
// Simpan reference di didChangeDependencies atau langsung di build
final local = AppLocalizations.of(context);

// Gunakan dengan null-safe fallback
AppBar(title: Text(local?.theme_title ?? 'Theme Customization')),

// Untuk button
ElevatedButton(
  onPressed: () { ... },
  child: Text(local?.theme_button_change ?? 'Apply Theme'),
),

// Untuk label
Text(local?.theme_color_harmony ?? 'Color Harmony'),
```

## Aturan Umum

- State `error` di page **wajib** punya UI sendiri dengan tombol retry
- Gunakan `when()` bukan `maybeWhen()` agar semua state ter-handle
- Gunakan `BlocBuilder` untuk rebuild UI, `BlocListener` untuk side effects (snackbar, navigasi)
- Page hanya import dari presentation layer sendiri dan domain entities
- Page **tidak boleh** import dari data layer
