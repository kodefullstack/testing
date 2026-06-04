// core/constants/error_constants.dart

class ErrorConstants {
  // coverage:ignore-start
  ErrorConstants._();
  // coverage:ignore-end

  // Generic Errors
  static const String genericError = 'Terjadi kesalahan. Silakan coba lagi.';
  static const String unexpectedError = 'Terjadi kesalahan yang tidak terduga.';

  // Network Errors
  static const String noInternet = 'Tidak ada koneksi internet';
  static const String connectionTimeout = 'Koneksi timeout. Silakan coba lagi.';
  static const String serverError = 'Server sedang bermasalah. Silakan coba lagi nanti.';

  // Auth Errors
  static const String invalidCredentials = 'Email atau password salah';
  static const String sessionExpired = 'Sesi Anda telah berakhir. Silakan login kembali.';
  static const String unauthorized = 'Anda tidak memiliki akses';

  // Validation Errors
  static const String emailRequired = 'Email wajib diisi';
  static const String emailInvalid = 'Format email tidak valid';
  static const String passwordRequired = 'Password wajib diisi';
  static const String passwordTooShort = 'Password minimal 8 karakter';
  static const String passwordMismatch = 'Password tidak sama';

  // Cache Errors
  static const String cacheError = 'Gagal memuat data cache';
  static const String noCachedData = 'Tidak ada data tersimpan';

  static const String dataExceptionDataEmpty = "DATA_EMPTY";
  static const String dataExceptionParsingError = "PARSING_ERROR";
  static const String dataExceptionUnknown = "UNKNOWN";
}
