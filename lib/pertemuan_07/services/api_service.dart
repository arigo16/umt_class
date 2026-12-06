// ============================================
// API SERVICE
// Pertemuan 07 - REST API & JSON Parsing
// ============================================
//
// Service class untuk melakukan HTTP request ke API.
// Best practice: pisahkan API calls dari widget/UI.
// API: project-api-v2 (Laravel Lumen)

import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../api_constants.dart';
import '../models/handphone_model.dart';
import '../models/color_model.dart';

/// Custom exception untuk API errors
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

/// Service class untuk API calls
class ApiService {
  // Singleton pattern
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;
  ApiService._internal();

  // ============================================
  // HELPER METHODS
  // ============================================

  /// Build full URL dari endpoint
  Uri _buildUrl(String endpoint) {
    return Uri.parse('${ApiConstants.baseUrl}$endpoint');
  }

  /// Handle HTTP response
  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    }

    final body = jsonDecode(response.body);
    final message = body['message'] ?? 'Something went wrong';

    switch (response.statusCode) {
      case 400:
        throw ApiException('Bad Request: $message', statusCode: 400);
      case 401:
        throw ApiException('Unauthorized: Please login again', statusCode: 401);
      case 403:
        throw ApiException('Forbidden: Access denied', statusCode: 403);
      case 404:
        throw ApiException('Not Found: $message', statusCode: 404);
      case 500:
        throw ApiException('Server Error: Please try again later', statusCode: 500);
      default:
        throw ApiException('Error: $message', statusCode: response.statusCode);
    }
  }

  // ============================================
  // HANDPHONE CRUD METHODS
  // ============================================

  /// GET - Fetch semua handphones
  Future<List<Handphone>> getHandphoneList() async {
    try {
      final response = await http.get(
        _buildUrl(ApiConstants.listHandphones),
        headers: ApiConstants.headers,
      );

      final List<dynamic> body = _handleResponse(response);
      return body
          .map((json) => Handphone.fromJson(json as Map<String, dynamic>))
          .toList();
    } on SocketException {
      throw ApiException('No internet connection');
    } on FormatException {
      throw ApiException('Invalid response format');
    }
  }

  /// POST - Tambah handphone baru
  Future<Handphone> createHandphone(Handphone handphone) async {
    try {
      final response = await http.post(
        _buildUrl(ApiConstants.addHandphone),
        headers: ApiConstants.headers,
        body: jsonEncode(handphone.toJson()),
      );

      final body = _handleResponse(response);
      return Handphone.fromJson(body['handphone'] as Map<String, dynamic>);
    } on SocketException {
      throw ApiException('No internet connection');
    } on FormatException {
      throw ApiException('Invalid response format');
    }
  }

  /// PUT - Update handphone
  Future<Handphone> updateHandphone(Handphone handphone) async {
    try {
      final response = await http.put(
        _buildUrl(ApiConstants.updateHandphone),
        headers: ApiConstants.headers,
        body: jsonEncode(handphone.toJson()),
      );

      final body = _handleResponse(response);
      return Handphone.fromJson(body['handphone'] as Map<String, dynamic>);
    } on SocketException {
      throw ApiException('No internet connection');
    } on FormatException {
      throw ApiException('Invalid response format');
    }
  }

  /// DELETE - Hapus handphone
  Future<bool> deleteHandphone(int id) async {
    try {
      final response = await http.delete(
        _buildUrl(ApiConstants.deleteHandphone(id)),
        headers: ApiConstants.headers,
      );

      _handleResponse(response);
      return true;
    } on SocketException {
      throw ApiException('No internet connection');
    } on FormatException {
      throw ApiException('Invalid response format');
    }
  }

  // ============================================
  // COLOR CRUD METHODS
  // ============================================

  /// GET - Fetch semua colors
  Future<List<ColorModel>> getColorList() async {
    try {
      final response = await http.get(
        _buildUrl(ApiConstants.listColors),
        headers: ApiConstants.headers,
      );

      final List<dynamic> body = _handleResponse(response);
      return body
          .map((json) => ColorModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on SocketException {
      throw ApiException('No internet connection');
    } on FormatException {
      throw ApiException('Invalid response format');
    }
  }

  /// POST - Tambah color baru
  Future<ColorModel> createColor(ColorModel color) async {
    try {
      final response = await http.post(
        _buildUrl(ApiConstants.addColor),
        headers: ApiConstants.headers,
        body: jsonEncode(color.toJson()),
      );

      final body = _handleResponse(response);
      return ColorModel.fromJson(body['color'] as Map<String, dynamic>);
    } on SocketException {
      throw ApiException('No internet connection');
    } on FormatException {
      throw ApiException('Invalid response format');
    }
  }

  /// PUT - Update color
  Future<ColorModel> updateColor(ColorModel color) async {
    try {
      final response = await http.put(
        _buildUrl(ApiConstants.updateColor),
        headers: ApiConstants.headers,
        body: jsonEncode(color.toJson()),
      );

      final body = _handleResponse(response);
      return ColorModel.fromJson(body['color'] as Map<String, dynamic>);
    } on SocketException {
      throw ApiException('No internet connection');
    } on FormatException {
      throw ApiException('Invalid response format');
    }
  }

  /// DELETE - Hapus color
  Future<bool> deleteColor(int id) async {
    try {
      final response = await http.delete(
        _buildUrl(ApiConstants.deleteColor(id)),
        headers: ApiConstants.headers,
      );

      _handleResponse(response);
      return true;
    } on SocketException {
      throw ApiException('No internet connection');
    } on FormatException {
      throw ApiException('Invalid response format');
    }
  }
}

// ============================================
// ALTERNATIVE: Static methods approach
// ============================================

/// Static API service untuk simple use cases
class HandphoneApiService {
  HandphoneApiService._();

  static const _baseUrl = ApiConstants.baseUrl;

  /// Fetch list handphones
  static Future<List<Handphone>> fetchAll() async {
    final url = Uri.parse('$_baseUrl${ApiConstants.listHandphones}');

    try {
      final response = await http.get(url, headers: ApiConstants.headers);

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        return data
            .map((json) => Handphone.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw ApiException('HTTP Error: ${response.statusCode}',
            statusCode: response.statusCode);
      }
    } on SocketException {
      throw ApiException('No internet connection. Please check your network.');
    } on FormatException {
      throw ApiException('Invalid JSON response from server.');
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Unexpected error: $e');
    }
  }

  /// Create handphone baru
  static Future<bool> create({
    required String name,
    required int colorId,
  }) async {
    final url = Uri.parse('$_baseUrl${ApiConstants.addHandphone}');

    final response = await http.post(
      url,
      headers: ApiConstants.headers,
      body: jsonEncode({
        'name': name,
        'color_id': colorId,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final body = jsonDecode(response.body);
      return body['handphone'] != null;
    }
    return false;
  }
}
