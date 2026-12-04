class ApiException implements Exception {
  final int statusCode;
  final String code;
  final String message;

  ApiException(
      this.statusCode,
      this.code,
      this.message,
      );

  @override
  String toString() {
    return message;
  }
}