class ProductModel {
  final String id;

  final String name;

  final String description;

  final String image;

  final double price;

  final double? oldPrice;

  final double rating;

  final int stock;

  final String categoryId;

  final String categoryName;

  final bool isFavorite;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.price,
    this.oldPrice,
    required this.rating,
    required this.stock,
    required this.categoryId,
    required this.categoryName,
    required this.isFavorite,
  });

  factory ProductModel.fromJson(
      Map<String, dynamic> json) {
    return ProductModel(
      id: json["_id"] ?? "",

      name: json["name"] ?? "",

      description: json["description"] ?? "",

      image: json["image"] ?? "",

      price: (json["price"] as num).toDouble(),

      oldPrice: json["old_price"] == null
          ? null
          : (json["old_price"] as num).toDouble(),

      rating: (json["rating"] ?? 5).toDouble(),

      stock: json["stock"] ?? 0,

      categoryId: json["category_id"] ?? "",

      categoryName: json["category_name"] ?? "",

      isFavorite: json["is_favorite"] ?? false,
    );
  }
}