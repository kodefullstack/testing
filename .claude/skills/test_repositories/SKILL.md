---
name: test_repositories
description: Aktivasi skill ini ketika user ingin membuat unit test untuk repository impl. Gunakan ketika user menyebut "/test_repositories", "test repository", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Test Repositories

Skill ini membuat unit test untuk repository impl menggunakan `mocktail`.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** `lib/features/{feature}/data/repositories/{subfeature}_repository_impl.dart`
2. **Baca** datasource abstract untuk tahu method yang di-mock
3. **Baca** model untuk tahu tipe data yang dikembalikan
4. **Buat** file test di `test/features/{feature}/data/repositories/{subfeature}_repository_impl_test.dart`

## Template Test Repository

```dart
// test/features/{feature}/data/repositories/{subfeature}_repository_impl_test.dart
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:flutter_clean_architecture/features/{feature}/data/datasources/{subfeature}/{subfeature}_datasource.dart';
import 'package:flutter_clean_architecture/features/{feature}/data/repositories/{subfeature}_repository_impl.dart';
import 'package:flutter_clean_architecture/features/{feature}/data/models/{subfeature}/{subfeature}_{tujuan}_model/{subfeature}_{tujuan}_model.dart';

class Mock{Subfeature}Datasource extends Mock implements {Subfeature}Datasource {}

void main() {
  late {Subfeature}RepositoryImpl repository;
  late Mock{Subfeature}Datasource mockDatasource;

  setUp(() {
    mockDatasource = Mock{Subfeature}Datasource();
    repository = {Subfeature}RepositoryImpl(mockDatasource);
  });

  group('methodName', () {
    final tModel = {SubfeatureTujuan}Model(fieldName: 'value');

    test('should return entity when datasource berhasil', () async {
      when(() => mockDatasource.methodName()).thenAnswer((_) async => tModel);

      final result = await repository.methodName();

      expect(result, isA<Right>());
      verify(() => mockDatasource.methodName()).called(1);
    });

    test('should return HttpFailure when datasource throw HTTPException', () async {
      when(() => mockDatasource.methodName())
          .thenThrow(HTTPException(404, 'Not found'));

      final result = await repository.methodName();

      expect(result, isA<Left>());
    });
  });
}
```

## Aturan

- Satu file test per repository impl
- Setiap `group` minimal **2 test**: sukses dan gagal
- Mock hanya dependency langsung (datasource)
- Nama test deskriptif: `'should return X when Y'`
