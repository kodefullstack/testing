// Template: Exception Type Baru
// Tambahkan di lib/core/errors/exception.dart

enum {Type}ErrorType {
  typeA,
  typeB,
  unknown,
}

class {Type}Exception implements Exception {
  final String message;
  final {Type}ErrorType type;

  const {Type}Exception(this.type, [this.message = '']);

  @override
  String toString() => '{Type}Exception(type: $type, message: $message)';
}
