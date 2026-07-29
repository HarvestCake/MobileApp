import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';

import '../models/user_model.dart';
import '../provider/api_client.dart';

class ProfileService {
  final Dio dio = ApiClient().dio;
  final GetStorage storage = GetStorage();

  String? get currentUserId {
    final userJson = storage.read("user");

    if (userJson is Map) {
      return (userJson["id"] ?? userJson["_id"])?.toString();
    }

    return null;
  }

  Future<UserModel?> getProfile() async {
    try {
      final userId = currentUserId;

      if (userId == null || userId.isEmpty) {
        return null;
      }

      final response = await dio.get("/profile/me/$userId");
      final payload = response.data;
      final data = payload is Map
          ? (payload["data"] is Map ? payload["data"] : payload)
          : null;

      if (data == null) {
        return null;
      }

      return UserModel.fromJson(Map<String, dynamic>.from(data));
    } on DioException catch (e) {
      print('DIO ERROR : ${e.response?.data}');
      return null;
    }
  }

  Future<void> updateProfile({
    required String name,
    required String email,
    String? image,
  }) async {
    final userId = currentUserId;

    if (userId == null || userId.isEmpty) {
      return;
    }

    await dio.put(
      "/profile/me/$userId",
      data: {
        "name": name,
        "email": email,
        "image": image,
      },
    );
  }

  Future<void> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    final userId = currentUserId;

    if (userId == null || userId.isEmpty) {
      return;
    }

    await dio.put(
      "/profile/change-password/$userId",
      data: {
        "old_password": oldPassword,
        "new_password": newPassword,
      },
    );
  }
}