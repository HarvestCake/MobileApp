import 'package:dio/dio.dart';

import '../models/banner_model.dart';
import '../provider/api_client.dart';

class BannerService {
  final Dio dio = ApiClient().dio;

  Future<List<BannerModel>> getBanners() async {
    final response = await dio.get("/banner");

    return (response.data as List)
        .map((e) => BannerModel.fromJson(e))
        .toList();
  }
}