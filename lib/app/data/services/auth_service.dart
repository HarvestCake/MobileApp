import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:harvest/app/data/models/user_model.dart';

import '../models/login_response.dart';
import '../provider/api_client.dart';

class AuthService {
  final Dio dio = ApiClient().dio;

  final GetStorage storage = GetStorage();

  /// LOGIN
  Future<LoginResponse> login({
    required String email,
    required String password,
  }) async {
    final response = await dio.post(
      "/auth/login",
      data: {"email": email, "password": password},
    );
    print(response.data);

    // Defensive: ensure response.data is a Map before parsing
    final data = response.data;
    if (data == null) {
      // Log raw response for debugging
      // ignore: avoid_print
      print(
        'AuthService.login: empty response data, raw response: ${response.toString()}',
      );
      throw DioException(
        requestOptions: response.requestOptions,
        error: 'Empty login response',
      );
    }

    if (data is! Map<String, dynamic>) {
      // Try converting to Map if possible
      try {
        final map = Map<String, dynamic>.from(data);
        final login = LoginResponse.fromJson(map);

        storage.write("token", login.accessToken);
        storage.write("isLogin", true);
        storage.write("token", login.accessToken);
        storage.write("isLogin", true);

        return login;
      } catch (e) {
        // ignore: avoid_print
        print(
          'AuthService.login: unexpected response type: ${data.runtimeType}, data: $data',
        );
        throw DioException(
          requestOptions: response.requestOptions,
          error: 'Invalid login response format',
        );
      }
    }

    final login = LoginResponse.fromJson(data);

    storage.write("token", login.accessToken);

    storage.write("isLogin", true);

    storage.write("token", login.accessToken);
    storage.write("isLogin", true);

    return login;
  }

  /// REGISTER
  Future<void> register({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    await dio.post(
      "/auth/register",
      data: {
        "name": name,
        "email": email,
        "password": password,
        "phone": phone,
      },
    );
  }

  /// LOGOUT
  Future<void> logout() async {
    storage.remove("token");
    storage.remove("user");
  }

  /// USER
  UserModel? get currentUser {
    final json = storage.read("user");

    if (json == null) return null;

    return UserModel.fromJson(Map<String, dynamic>.from(json));
  }

  bool isLoggedIn() {
    return storage.hasData("token");
  }

  String? getToken() {
    return storage.read("token");
  }

  Future<UserModel> getMe() async {
    final response = await dio.get("/auth/me");

    final data = response.data["data"];

    final user = UserModel.fromJson(data);

    storage.write("user", user.toJson());

    return user;
  }

  String? get role {
    final json = storage.read("user");

    if (json == null) return null;

    return json["role"];
  }
}
