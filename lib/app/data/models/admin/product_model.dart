class ProductModel {
  final String id;
  final String categoryId;
  final String name;
  final String description;
  final int price;
  final int stock;
  final String image;
  final double rating;
  final bool isPopular;
  final bool isNew;

  ProductModel({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.description,
    required this.price,
    required this.stock,
    required this.image,
    required this.rating,
    required this.isPopular,
    required this.isNew,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["_id"]?.toString() ?? json["id"]?.toString() ?? "",
      categoryId: json["category_id"]?.toString() ?? json["categoryId"]?.toString() ?? "",
      name: json["name"]?.toString() ?? "",
      description: json["description"]?.toString() ?? "",
      price: (json["price"] is num) ? (json["price"] as num).toInt() : 0,
      stock: (json["stock"] is num) ? (json["stock"] as num).toInt() : 0,
      image: json["image"]?.toString() ?? "",
      rating: (json["rating"] is num) ? (json["rating"] as num).toDouble() : 0.0,
      isPopular: json["is_popular"] ?? json["isPopular"] ?? false,
      isNew: json["is_new"] ?? json["isNew"] ?? false,
    );
  }

  Object? toJson() {}
}