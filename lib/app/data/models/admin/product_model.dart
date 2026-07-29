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
      id: json["_id"] ?? json["id"] ?? "",
      categoryId: json["category_id"] ?? "",
      name: json["name"] ?? "",
      description: json["description"] ?? "",
      price: json["price"] ?? 0,
      stock: json["stock"] ?? 0,
      image: json["image"] ?? "",
      rating: (json["rating"] ?? 0).toDouble(),
      isPopular: json["is_popular"] ?? false,
      isNew: json["is_new"] ?? false,
    );
  }
}