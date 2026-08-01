import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

class ApiClient {
  ApiClient._internal();

  static final ApiClient _instance = ApiClient._internal();

  factory ApiClient() => _instance;

  static String resolveBaseUrl({required bool isWeb, required bool isAndroid}) {
    if (isWeb) {
      return 'http://127.0.0.1:8000';
    }

    if (isAndroid) {
      return 'http://10.0.2.2:8000';
    }

    return 'http://127.0.0.1:8000';
  }

  static String resolveBaseUrlForPlatform(TargetPlatform platform) {
    if (platform == TargetPlatform.android) {
      return 'http://10.0.2.2:8000';
    }

    return 'http://127.0.0.1:8000';
  }

  static List<String> resolveCandidateBaseUrls({
    required bool isWeb,
    required bool isAndroid,
  }) {
    if (isWeb) {
      return ['http://127.0.0.1:8000'];
    }

    if (isAndroid) {
      return ['http://10.0.2.2:8000', 'http://127.0.0.1:8000'];
    }

    return ['http://127.0.0.1:8000'];
  }

  final GetStorage storage = GetStorage();

  late final Dio dio = Dio(
    BaseOptions(
      baseUrl: resolveBaseUrlForPlatform(
        defaultTargetPlatform,
      ),

      connectTimeout: const Duration(seconds: 20),

      receiveTimeout: const Duration(seconds: 20),

      headers: {
        "Content-Type": "application/json",
      },
    ),
  )..interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          final token = storage.read("token");

          if (token != null) {
            options.headers["Authorization"] =
                "Bearer $token";
          }

          return handler.next(options);
        },

        onResponse: (response, handler) {
          return handler.next(response);
        },

        onError: (error, handler) {
          print("DIO ERROR : ${error.response?.data}");

          return handler.next(error);
        },
      ),
    );
}