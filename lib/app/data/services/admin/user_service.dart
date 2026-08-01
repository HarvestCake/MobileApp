import 'package:dio/dio.dart';
import 'package:harvest/app/data/models/admin/user_model.dart';
import 'package:harvest/app/data/provider/api_client.dart';


class UserService {
  final Dio dio = ApiClient().dio;

  static List<AdminUserModel> parseUsers(dynamic responseData) {
    if (responseData is List) {
      return responseData
          .whereType<Map>()
          .map((e) => AdminUserModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    }

    if (responseData is Map) {
      final payload = responseData['data'] ?? responseData['items'] ?? responseData['results'];

      if (payload is List) {
        return payload
            .whereType<Map>()
            .map((e) => AdminUserModel.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }

      if (payload is Map) {
        return [AdminUserModel.fromJson(Map<String, dynamic>.from(payload))];
      }
    }

    return [];
  }

  Future<List<AdminUserModel>> getUsers() async {
    final response = await dio.get('/auth/users');
    return parseUsers(response.data);
  }

  Future<void> createUser({
    required String name,
    required String email,
    required String password,
    String phone = '',
    String role = 'user',
  }) async {
    await dio.post(
      '/auth/users',
      data: {
        'name': name,
        'email': email,
        'password': password,
        'phone': phone,
        'role': role,
      },
    );
  }

  Future<void> updateRole(String id, String role) async {
    await dio.put(
      '/auth/users/$id/role',
      data: {'role': role},
    );
  }

  Future<void> deleteUser(String id) async {
    await dio.delete('/auth/users/$id');
  }
}