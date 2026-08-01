class AdminUserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role;

  AdminUserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
  });

  factory AdminUserModel.fromJson(Map<String, dynamic> json) {
    final role = (json['role'] ?? json['roles'] ?? 'user').toString().trim();

    return AdminUserModel(
      id: (json['_id'] ?? json['id'] ?? '').toString(),
      name: (json['name'] ?? json['username'] ?? json['full_name'] ?? 'User').toString(),
      email: (json['email'] ?? '').toString(),
      phone: (json['phone'] ?? json['phone_number'] ?? json['mobile'] ?? '').toString(),
      role: role.isEmpty ? 'user' : role,
    );
  }
}