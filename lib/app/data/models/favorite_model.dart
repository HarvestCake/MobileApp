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
    final rawId = json["id"] ?? json["_id"] ?? "";

    return FavoriteModel(
      id: rawId.toString(),

      product: ProductModel.fromJson(
        json["product"],
      ),
    );
  }
}