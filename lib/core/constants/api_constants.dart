class ApiConstants {
  ApiConstants._();

  // Base URLs
  static const String baseUrl = 'https://localhost:3000';
  static const String baseUrlDev = 'https://localhost:3000';
  static const String baseUrlStaging = 'https://localhost:3000';

  // API Versions
  static const String apiVersion = 'v1';

  // Headers
  static const String headerVersionCode = 'VersionCode';
  static const String headerContentType = 'Content-Type';
  static const String headerAccept = 'Accept';
  static const String headerAuthorization = 'Authorization';
  static const String headerBearerPrefix = 'Bearer';

  // Content Types
  static const String contentTypeJson = 'application/json';
  static const String contentTypeFormData = 'multipart/form-data';

  // Response Key
  static const String keyResponseStatus = 'status';
  static const String keyResponseStatusCode = 'status_code';
  static const String keyAccessToken = 'access_token';

  // Response Value
  static const String valResponseSuccess = 'success';
  static const String valResponseFailed = 'failed';
  static const int valResponse200 = 200;

  // Timeouts (milliseconds)
  static const int connectionTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000;
  static const int sendTimeout = 30000;

  // Status Codes
  static const int statusOk = 200;
  static const int statusCreated = 201;
  static const int statusAccepted = 202;
  static const int statusNoContent = 204;
  static const int statusBadRequest = 400;
  static const int statusUnauthorized = 401;
  static const int statusPaymentRequired = 402;
  static const int statusForbidden = 403;
  static const int statusNotFound = 404;
  static const int statusMethodNotAllowed = 405;
  static const int statusNotAcceptable = 406;
  static const int statusProxyAuthenticationRequired = 407;
  static const int statusRequestTimeout = 408;
  static const int statusConflict = 409;
  static const int statusGone = 410;
  static const int statusLengthRequired = 411;
  static const int statusPreconditionFailed = 412;
  static const int statusPayloadTooLarge = 413;
  static const int statusUriTooLong = 414;
  static const int statusUnsupportedMediaType = 415;
  static const int statusRangeNotSatisfiable = 416;
  static const int statusExpectationFailed = 417;
  static const int statusImATeapot = 418;
  static const int statusUnprocessableEntity = 422;
  static const int statusLocked = 423;
  static const int statusFailedDependency = 424;
  static const int statusUpgradeRequired = 426;
  static const int statusPreconditionRequired = 428;
  static const int statusTooManyRequests = 429;
  static const int statusRequestHeaderFieldsTooLarge = 431;
  static const int statusUnavailableForLegalReasons = 451;
  static const int statusBadCertificate = 495;
  static const int statusInternalServerError = 500;
  static const int statusNotImplemented = 501;
  static const int statusBadGateway = 502;
  static const int statusServiceUnavailable = 503;
  static const int statusGatewayTimeout = 504;
  static const int statusHttpVersionNotSupported = 505;
  static const int statusInsufficientStorage = 507;
  static const int statusLoopDetected = 508;
  static const int statusNotExtended = 510;
  static const int statusNetworkAuthenticationRequired = 511;
  static const int statusHttpUnknown = 0;

  // Dio-specific status codes
  static const int statusSendTimeout = 4001;
  static const int statusReceiveTimeout = 4002;
  static const int statusRequestCancelled = 4003;
  static const int statusConnectionError = 4004;
  static const int statusNoInternet = 4005;
  static const int statusParsingError = 4006;

  // Status Messages
  static const String statusHttpUnknownMessage = 'Unknown HTTP error';
  static const String statusRequestCancelledMessage = 'Request was cancelled';
  static const String statusConnectionErrorMessage = 'Connection error';
  static const String statusNoInternetMessage = 'No internet connection';
}
