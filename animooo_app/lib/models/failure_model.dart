class AuthFailureModel {
  final num statusCode;
  final List<String>? error;

  AuthFailureModel({required this.statusCode, this.error});

  factory AuthFailureModel.fromJson(Map<String, dynamic> json) {
    return AuthFailureModel(
      statusCode: json['statusCode'],
      error: List<String>.from(json['error'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {'statusCode': statusCode, 'error': error};
  }
}
