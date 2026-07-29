class UserModel {
  final String id;
  final String name;
  final String email;
  final String? image;
  final String role;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.image,
    required this.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final rawId = json["id"] ?? json["_id"] ?? "";
    final rawImage = json["image"] ?? json["photo"];

    return UserModel(
      id: rawId.toString(),
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      image: rawImage?.toString(),
      role: json["role"] ?? "user",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "_id": id,
      "name": name,
      "email": email,
      "image": image,
      "photo": image,
      "role": role,
    };
  }
}