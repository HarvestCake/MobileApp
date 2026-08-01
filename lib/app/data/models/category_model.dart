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
    final rawId = (json['id'] ?? json['_id'] ?? '').toString().trim();

    return CategoryModel(
      id: rawId,
      name: (json['name'] ?? '').toString(),
      icon: (json['icon'] ?? json['image'] ?? '').toString(),
    );
  }
}