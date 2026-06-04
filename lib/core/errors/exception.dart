/// Thrown when server returns error (4xx, 5xx) or Dio-specific errors.
class HTTPException implements Exception {
  final int statusCode;
  final String message;

  HTTPException([this.statusCode = 401, this.message = 'HTTP Exception']);
}

/// Thrown when local data parsing fails (JSON decode, type cast, etc).
class DataException implements Exception {
  final String statusCode;
  final String message;

  DataException([this.statusCode = 'Unknown', this.message = '']);
}

/// Thrown when SQLite / database operation fails.
class DatabaseException implements Exception {
  final String message;
  final DatabaseErrorType type;

  DatabaseException([this.message = 'Database error', this.type = DatabaseErrorType.unknown]);
}

enum DatabaseErrorType {
  insert,
  update,
  delete,
  query,
  open,
  constraintViolation,
  unknown,
}

/// Thrown when file system operation fails (read, write, pick, etc).
class FileException implements Exception {
  final String message;
  final FileErrorType type;

  FileException([this.message = 'File error', this.type = FileErrorType.unknown]);
}

enum FileErrorType {
  notFound,
  permissionDenied,
  unsupportedFormat,
  tooLarge,
  unknown,
}
