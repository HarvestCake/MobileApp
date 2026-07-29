import 'product_model.dart';

class FavoriteModel {
  final String id;

  final ProductModel product;

  FavoriteModel({
    required this.id,
    required this.product,
  });

  factory FavoriteModel.fromJson(
      Map<String, dynamic> json) {
    return FavoriteModel(
      id: json["_id"] ?? "",

      product: ProductModel.fromJson(
        json["product"],
      ),
    );
  }
}