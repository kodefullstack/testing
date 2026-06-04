---
name: test_blocs
description: Aktivasi skill ini ketika user ingin membuat unit test untuk bloc. Gunakan ketika user menyebut "/test_blocs", "test bloc", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Test Blocs

Skill ini membuat unit test untuk bloc menggunakan `mocktail` dan `bloc_test`.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** `lib/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_bloc.dart`
2. **Baca** usecase untuk tahu method yang di-mock
3. **Baca** entity untuk tahu tipe data expected
4. **Buat** file test di `test/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_bloc_test.dart`

## Template Test Bloc

```dart
// test/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_bloc_test.dart
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_clean_architecture/features/{feature}/domain/usecases/{subfeature}/{subfeature}_{aksi}_usecase.dart';
import 'package:flutter_clean_architecture/features/{feature}/domain/entities/{subfeature}/{subfeature}_{tujuan}_entity/{subfeature}_{tujuan}_entity.dart';
import 'package:flutter_clean_architecture/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_bloc.dart';
import 'package:flutter_clean_architecture/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_event.dart';
import 'package:flutter_clean_architecture/features/{feature}/presentation/blocs/{subfeature}/{subfeature}_state.dart';
import 'package:flutter_clean_architecture/core/errors/http_failure/http_failure.dart';

class Mock{SubfeatureAksi}Usecase extends Mock implements {SubfeatureAksi}Usecase {}

void main() {
  late {Subfeature}Bloc bloc;
  late Mock{SubfeatureAksi}Usecase mockUsecase;

  setUp(() {
    mockUsecase = Mock{SubfeatureAksi}Usecase();
    bloc = {Subfeature}Bloc(mockUsecase);
  });

  tearDown(() => bloc.close());

  group('eventName', () {
    final tEntity = {SubfeatureTujuan}Entity(fieldName: 'value');

    blocTest<{Subfeature}Bloc, {Subfeature}State>(
      'emit [loaded] ketika usecase berhasil',
      build: () {
        when(() => mockUsecase()).thenAnswer((_) async => Right(tEntity));
        return bloc;
      },
      act: (bloc) => bloc.add(const {Subfeature}Event.eventName()),
      expect: () => [isA<_{Subfeature}Loaded>()],
    );

    blocTest<{Subfeature}Bloc, {Subfeature}State>(
      'emit [error] ketika usecase gagal',
      build: () {
        when(() => mockUsecase())
            .thenAnswer((_) async => const Left(HttpFailure.noInternet('No internet')));
        return bloc;
      },
      act: (bloc) => bloc.add(const {Subfeature}Event.eventName()),
      expect: () => [isA<_{Subfeature}Error>()],
    );
  });
}
```

## Aturan

- Satu file test per bloc
- Setiap `group` minimal **2 test**: sukses dan gagal
- Mock hanya dependency langsung (usecase, bukan repository)
- `tearDown()` wajib panggil `bloc.close()`
- Nama test deskriptif: `'emit [state] ketika ...'`
