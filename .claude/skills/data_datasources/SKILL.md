---
name: data_datasources
description: Aktivasi skill ini ketika user ingin membuat atau mengisi datasource (abstract + impl) di layer data. Gunakan ketika user menyebut "/data_datasources", "buat datasource", atau memberikan input format {feature}.{subfeature}.
---

# Skill: Data Datasources

Skill ini mengisi datasource abstract dan datasource impl di layer data.

## Pilih Sumber Data

Datasource bisa mengambil dari 4 sumber. Pilih sesuai field **"Sumber Data"** di blueprint subfeature:

- **HTTP internal** → `callApi()` + Dio (API internal, body `{status, data}`)
- **HTTP external** → `callExternalApi()` + Dio (API pihak ketiga, return `Map` langsung)
- **LOCAL_DB** → `callLocal()` + sqflite (`Database`)
- **FILE** → `callFile()` + `dart:io` (`File`)

Datasource **HARUS** memilih helper sesuai field "Sumber Data" di blueprint. Jika tidak disebut, HTTP internal jadi default.

## Validasi Input

Input wajib dalam format `{feature}.{subfeature}`. Jika salah, tolak dan minta ulang.

## Langkah Eksekusi

1. **Baca** entity di `lib/features/{feature}/domain/entities/` sebagai referensi field
2. **Baca** repository abstract di `lib/features/{feature}/domain/repositories/`
3. **Baca** model di `lib/features/{feature}/data/models/` untuk tahu return type
4. **Tulis** datasource abstract dan datasource impl

## Template Datasource Abstract

```dart
// lib/features/{feature}/data/datasources/{subfeature}/{subfeature}_datasource.dart
import 'package:flutter_clean_architecture/features/{feature}/data/models/{subfeature}/{subfeature}_{tujuan}_model/{subfeature}_{tujuan}_model.dart';

abstract class {Subfeature}Datasource {
  Future<{SubfeatureTujuan}Model> methodName(/* params */);
}
```

## Template Datasource Impl

```dart
// lib/features/{feature}/data/datasources/{subfeature}/{subfeature}_datasource_impl.dart
import 'package:dio/dio.dart';
import 'package:flutter_clean_architecture/core/errors/exception.dart';
import 'package:flutter_clean_architecture/core/errors/exception_throw.dart';
import 'package:flutter_clean_architecture/features/{feature}/data/datasources/{subfeature}/{subfeature}_datasource.dart';
import 'package:flutter_clean_architecture/features/{feature}/data/models/{subfeature}/{subfeature}_{tujuan}_model/{subfeature}_{tujuan}_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class {Subfeature}DatasourceImpl with ExceptionThrow implements {Subfeature}Datasource {
  final Dio dio;
  @override
  final SharedPreferences prefs;
  {Subfeature}DatasourceImpl(this.dio, this.prefs);

  @override
  Future<{SubfeatureTujuan}Model> methodName() async {
    // Internal API — gunakan callApi()
    // return await callApi(() => dio.post('/endpoint'), (data) => {SubfeatureTujuan}Model.fromJson(data));

    // External API — gunakan callExternalApi()
    // final data = await callExternalApi(() => dio.get('https://api.example.com/endpoint'));
    // return {SubfeatureTujuan}Model.fromJson(data);
  }
}
```

## Template Datasource Impl — LOCAL_DB (sqflite)

```dart
// lib/features/{feature}/data/datasources/{subfeature}/{subfeature}_datasource_impl.dart
import 'package:sqflite/sqflite.dart';
import 'package:flutter_clean_architecture/core/errors/exception_throw.dart';
import 'package:flutter_clean_architecture/features/{feature}/data/datasources/{subfeature}/{subfeature}_datasource.dart';
import 'package:flutter_clean_architecture/features/{feature}/data/models/{subfeature}/{subfeature}_{tujuan}_model/{subfeature}_{tujuan}_model.dart';

class {Subfeature}DatasourceImpl with ExceptionThrow implements {Subfeature}Datasource {
  final Database db;
  {Subfeature}DatasourceImpl(this.db);

  @override
  Future<{SubfeatureTujuan}Model> getX() async {
    return callLocal(() async {
      final rows = await db.query('{table}', /* where, whereArgs */);
      return {SubfeatureTujuan}Model.fromJson(rows.first);
    });
  }

  @override
  Future<void> saveX({SubfeatureTujuan}Model model) async {
    return callLocal(() async {
      await db.insert('{table}', model.toJson(),
        conflictAlgorithm: ConflictAlgorithm.replace);
    });
  }
}
```

## Template Datasource Impl — FILE

Bungkus operasi `dart:io` `File(...)` dengan `callFile()`. Cocok untuk export PDF, simpan/baca gambar, dsb.

```dart
import 'dart:io';
import 'package:flutter_clean_architecture/core/errors/exception_throw.dart';
import 'package:flutter_clean_architecture/features/{feature}/data/datasources/{subfeature}/{subfeature}_datasource.dart';

class {Subfeature}DatasourceImpl with ExceptionThrow implements {Subfeature}Datasource {
  @override
  Future<void> saveFile(String path, List<int> bytes) async {
    return callFile(() async {
      await File(path).writeAsBytes(bytes);
    });
  }

  @override
  Future<String> readFile(String path) async {
    return callFile(() => File(path).readAsString());
  }
}
```

## Aturan

- **callApi()** → internal API dengan wrapper `{status, data}` di body response
- **callExternalApi()** → external API, return `Map<String, dynamic>` langsung
- **callLocal()** → operasi sqflite/DB, lempar `DatabaseException` via mixin
- **callFile()** → operasi file I/O, lempar `FileException` via mixin
- Pilih helper sesuai field **"Sumber Data"** di blueprint; HTTP internal tetap default jika tidak disebut
- Datasource **LOCAL_DB** terima `Database` lewat konstruktor (bukan Dio); injector daftarkan `Database` instance
- Datasource **lempar exception** (`HTTPException`, `DataException`, `DatabaseException`, `FileException`) — jangan tangkap sendiri
- Datasource impl **wajib** pakai `ExceptionThrow` mixin
- Abstract class mendefinisikan kontrak method yang sama dengan repository abstract
