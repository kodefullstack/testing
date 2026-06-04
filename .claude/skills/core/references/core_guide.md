# Core Guide

Panduan arsitektur exception/failure di layer core.

## Alur Exception → Failure

```
Datasource
  └─ lempar: HTTPException, DataException, DatabaseException, FileException
       ↓
Repository (via handler mixin)
  └─ callSource()  → tangkap semua, return Either<BaseFailure, T>
  └─ callDatabase() → tangkap DatabaseException
  └─ callFile()    → tangkap FileException
       ↓
Usecase → hanya handle Either, tidak tangkap exception
       ↓
Bloc   → hanya handle Either, emit state.error(failure.message)
```

## Exception Types (lib/core/errors/exception.dart)

| Class | Dilempar di | Kebutuhan |
|---|---|---|
| `HTTPException(statusCode, message)` | Datasource HTTP | API error |
| `DataException(statusCode, message)` | Datasource parsing | Data malformed |
| `DatabaseException(type, message)` | Datasource SQLite | DB error |
| `FileException(type, message)` | Datasource file | File error |

## Handler Mixins

| Mixin | Method | Dipakai di |
|---|---|---|
| `ExceptionThrow` | `callApi()`, `callExternalApi()` | DatasourceImpl |
| `ExceptionHandler` | `callSource()` | RepositoryImpl (HTTP/Data) |
| `DatabaseHandler` | `callDatabase()` | RepositoryImpl (SQLite) |
| `FileHandler` | `callFile()` | RepositoryImpl (file ops) |

## Menambah Exception/Failure Baru

1. Tambah enum ErrorType di `exception.dart`
2. Tambah class Exception di `exception.dart`
3. Buat `{type}_failure.dart` dengan freezed
4. Jalankan build_runner
5. Tambah handler mixin `{Type}Handler`
6. Update `callSource()` di `exception_handler.dart` untuk catch exception baru
