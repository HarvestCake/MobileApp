class CategoryModel {
  final String id;
  final String name;
  final String icon;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    final rawId = (json["_id"] ?? json["id"] ?? '').toString().trim();
    final fallbackId = rawId.isEmpty ? (json['name'] ?? '').toString().trim() : rawId;

    return CategoryModel(
      id: fallbackId,
      name: (json['name'] ?? '').toString(),
      icon: (json['icon'] ?? json['image'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "icon": icon,
    };
  }
}