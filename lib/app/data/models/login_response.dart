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
    final data = json["data"] is Map ? json["data"] as Map<String, dynamic> : <String, dynamic>{};

    return LoginResponse(
      status: json["status"] ?? false,
      message: json["message"] ?? "",
      accessToken: (data["access_token"] ?? json["access_token"] ?? json["token"] ?? "").toString(),
      tokenType: (data["token_type"] ?? json["token_type"] ?? "bearer").toString(),
    );
  }
}