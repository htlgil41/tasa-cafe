class TasaApiException implements Exception {
  final String message;
  final int? statusCode;

  TasaApiException(this.message, [this.statusCode]);

  @override
  String toString() => "TasaApiException: $message (Status: $statusCode)";
}
