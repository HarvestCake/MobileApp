class LoginResponse {
  final bool status;
  final String message;
  final String accessToken;
  final String tokenType;

  LoginResponse({
    required this.status,
    required this.message,
    required this.accessToken,
    required this.tokenType,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    final data = json["data"] ?? {};

    return LoginResponse(
      status: json["status"] ?? false,
      message: json["message"] ?? "",
      accessToken: data["access_token"] ?? "",
      tokenType: data["token_type"] ?? "bearer",
    );
  }
}