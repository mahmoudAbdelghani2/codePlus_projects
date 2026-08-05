class ServerException implements Exception {
  final String message;
  final Map<String, dynamic>? data;
  final int? statusCode;
  ServerException({required this.message, this.data, this.statusCode});

  @override
  String toString() {
    return message;
  }
}
