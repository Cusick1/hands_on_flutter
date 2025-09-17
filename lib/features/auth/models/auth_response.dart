class AuthResponse {
  final int statusCode;
  final String message;

  AuthResponse({required this.statusCode, required this.message});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      statusCode: json['status_code'],
      message: json['message'],
    );
  }
}
