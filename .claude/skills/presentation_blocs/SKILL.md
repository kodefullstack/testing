---
name: presentation_blocs
description: Aktivasi skill ini ketika user ingin membuat atau mengisi bloc (event, state, bloc) di layer presentation. Gunakan ketika user menyebut "/presentation_blocs", "buat bloc", "buat event", "buat state", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Presentation Blocs

Skill ini mengisi event (freezed), state (freezed), dan bloc di layer presentation.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** usecase di `lib/features/{feature}/domain/usecases/{subfeature}/` untuk tahu list method
2. **Baca** entity di `lib/features/{feature}/domain/entities/` untuk tahu return type
3. **Tulis** event, state, dan bloc
4. **Jalankan** `dart run build_runner build --delete-conflicting-outputs`

## Template Event (Freezed)

```dart
// lib/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_event.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part '{subfeature}_event.freezed.dart';

@freezed
class {Subfeature}Event with _${Subfeature}Event {
  const factory {Subfeature}Event.eventName(/* params */) = _EventName;
}
```

## Template State (Freezed)

```dart
// lib/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_state.dart
import 'package:freezed_annotation/freezed_annotation.dart';

part '{subfeature}_state.freezed.dart';

@freezed
class {Subfeature}State with _${Subfeature}State {
  const factory {Subfeature}State.initial() = _{Subfeature}Initial;
  const factory {Subfeature}State.loading() = _{Subfeature}Loading;
  const factory {Subfeature}State.error(String message) = _{Subfeature}Error;
  const factory {Subfeature}State.loaded(EntityType data) = _{Subfeature}Loaded;
}
```

## Pola Anti-Flicker: Satu State + Enum Substate

### Masalah: Multiple State Classes dengan Data Sama

Jika ada 2+ state classes yang membawa data sama tapi beda "fase" (mis. `success(data)`, `updated(data)`, `changed(data)`), setiap emit state baru akan trigger UI rebuild → **UI flicker**.

Contoh masalah:
```dart
// ❌ FLICKER: 3 state dengan data sama
const factory ThemeState.success(ThemeData data) = _ThemeSuccess;
const factory ThemeState.updated(ThemeData data) = _ThemeUpdated;
const factory ThemeState.changed(ThemeData data) = _ThemeChanged;

// UI rebuild 3x meski data sama → flicker
```

### Solusi: Satu State + Enum Substate

Satukan jadi **satu state dengan enum substate**. State tetap satu, cuma enum berubah → **UI tidak flicker**.

```dart
// ✅ NO FLICKER: 1 state + enum substate
@freezed
class ThemeState with _$ThemeState {
  const factory ThemeState.initial() = _ThemeInitial;
  const factory ThemeState.loading() = _ThemeLoading;
  const factory ThemeState.configured({
    required ThemeConfigEntity config,
    required ThemeData themeData,
    required List<Color> harmonyColors,
    @Default(ThemeConfigured.currentTheme) ThemeConfigured configured,
  }) = _ThemeConfigured;
  const factory ThemeState.error(String message) = _ThemeError;
}

enum ThemeConfigured { newTheme, currentTheme }
```

**Keuntungan:**
- State tetap satu (`configured`) → UI rebuild sekali
- Enum berubah (`newTheme` → `currentTheme`) → tidak trigger rebuild
- Data konsisten, cuma "fase" yang berubah

### Kapan Pakai Pola Ini

Gunakan ketika ada 2+ state yang:
- Membawa data **sama** (tipe dan struktur identik)
- Beda "fase" atau "konteks" (mis. initial load vs refresh, currentTheme vs newTheme, etc)
- Perlu ditampilkan di UI tanpa flicker

### Handling di UI

```dart
// Di widget:
BlocBuilder<ThemeBloc, ThemeState>(
  builder: (context, state) {
    state.whenOrNull(
      configured: (config, themeData, harmonyColors, subState) {
        if (subState == ThemeConfigured.currentTheme) {
          // Handle currentTheme: tampilkan theme yang sedang aktif
          return ThemePreview(themeData: themeData);
        } else if (subState == ThemeConfigured.newTheme) {
          // Handle newTheme: tampilkan preview theme baru
          return ThemePreviewNew(themeData: themeData);
        }
      },
      error: (message) => ErrorWidget(message: message),
      loading: () => LoadingWidget(),
      initial: () => SizedBox.shrink(),
    );
    return Scaffold(...);
  },
)
```

## Template Bloc

```dart
// lib/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_bloc.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_clean_architecture/features/{feature}/domain/usecases/{subfeature}/{subfeature}_{aksi}_usecase.dart';
import 'package:flutter_clean_architecture/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_event.dart';
import 'package:flutter_clean_architecture/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_state.dart';

class {Subfeature}Bloc extends Bloc<{Subfeature}Event, {Subfeature}State> {
  final {SubfeatureAksi}Usecase _{subfeature}Usecase;

  {Subfeature}Bloc(this._{subfeature}Usecase) : super(const {Subfeature}State.initial()) {
    on<{Subfeature}Event>((event, emit) async {
      await event.when(
        eventName: () => _handleEvent(emit),
      );
    });
  }

  Future<void> _handleEvent(Emitter<{Subfeature}State> emit) async {
    emit(const {Subfeature}State.loading());
    final result = await _{subfeature}Usecase();
    result.fold(
      (failure) => emit({Subfeature}State.error(failure.message)),
      (data) => emit({Subfeature}State.loaded(data)),
    );
  }
}
```

## Aturan

- State **wajib** punya variant `error(String message)`
- Bloc **tidak** emit loading manual — delegasi ke `AppStatusBloc` via usecase
- Gunakan `when()` bukan `maybeWhen()` agar semua event ter-handle
- Jika ada 2+ state dengan data sama tapi beda fase, gunakan pola satu state + enum substate untuk mencegah UI flicker. Lihat contoh `ThemeState.configured()`
- Setelah tulis event/state, **wajib** jalankan build_runner

## Setelah Menulis File

```bash
dart run build_runner build --delete-conflicting-outputs
```
