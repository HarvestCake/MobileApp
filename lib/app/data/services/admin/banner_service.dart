import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

import '../../models/admin/banner_model.dart';
import '../../provider/api_client.dart';

class BannerService {
  final Dio dio = ApiClient().dio;

  Future<List<BannerModel>> getBanner() async {
    final response = await dio.get('/banner/');
    // Debug: log the raw response for troubleshooting
    try {
      print('DEBUG: GET /banner/ response => ${response.data}');
    } catch (_) {}
    final payload = response.data is Map<String, dynamic>
        ? (response.data['data'] ?? response.data)
        : response.data;

    if (payload is List) {
      return payload.map((e) => BannerModel.fromJson(e)).toList();
    }

    return [];
  }

  Future<void> createBanner(BannerModel banner) async {
    final body = await _buildRequestBody(banner);
    try {
      final response = await dio.post('/banner/', data: body, options: Options(contentType: Headers.jsonContentType));
      try {
        print('DEBUG: POST /banner/ response => ${response.data}');
      } catch (_) {}
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data?.toString() ?? 'Server error');
      }
      rethrow;
    }
  }

  Future<void> updateBanner(BannerModel banner) async {
    final body = await _buildRequestBody(banner);
    try {
      final response = await dio.put('/banner/${banner.id}', data: body, options: Options(contentType: Headers.jsonContentType));
      try {
        print('DEBUG: PUT /banner/${banner.id} response => ${response.data}');
      } catch (_) {}
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data?.toString() ?? 'Server error');
      }
      rethrow;
    }
  }

  Future<void> deleteBanner(String id) async {
    try {
      await dio.delete('/banner/$id');
    } on DioException catch (e) {
      if (e.response != null) {
        throw Exception(e.response?.data?.toString() ?? 'Server error');
      }
      rethrow;
    }
  }

  Future<Map<String, dynamic>> _buildRequestBody(BannerModel banner) async {
    if (banner.image.startsWith('data:image')) {
      return {
        'title': banner.title,
        'subtitle': banner.subtitle,
        'image': banner.image,
      };
    }

    final file = File(banner.image);
    if (file.existsSync()) {
      final bytes = await file.readAsBytes();
      final mimeType = _mimeTypeForPath(banner.image);
      final base64 = base64Encode(bytes);
      return {
        'title': banner.title,
        'subtitle': banner.subtitle,
        'image': 'data:$mimeType;base64,$base64',
      };
    }

    return {
      'title': banner.title,
      'subtitle': banner.subtitle,
      'image': banner.image,
    };
  }

  String _mimeTypeForPath(String path) {
    final lower = path.toLowerCase();
    if (lower.endsWith('.png')) return 'image/png';
    if (lower.endsWith('.jpg') || lower.endsWith('.jpeg')) return 'image/jpeg';
    if (lower.endsWith('.webp')) return 'image/webp';
    return 'application/octet-stream';
  }
}