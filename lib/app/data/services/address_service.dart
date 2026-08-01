import 'package:dio/dio.dart';
import '../models/address_model.dart';
import '../provider/api_client.dart';

class AddressService {
  final Dio dio = ApiClient().dio;

  Future<List<AddressModel>> getAddress(String userId) async {
    final response = await dio.get("/address/$userId");

    return (response.data["data"] as List)
        .map((e) => AddressModel.fromJson(e))
        .toList();
  }

  Future<void> addAddress(AddressModel model) async {
    await dio.post(
      "/address/",
      data: model.toJson(),
    );
  }

  Future<void> updateAddress(
      String id,
      AddressModel model,
      ) async {
    await dio.put(
      "/address/$id",
      data: model.toJson(),
    );
  }

  Future<void> deleteAddress(String id) async {
    await dio.delete("/address/$id");
  }

  Future<void> setDefault(String id) async {
    await dio.put("/address/default/$id");
  }
}