import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_clean_architecture/core/api/api_custom_interceptor.dart';
import 'package:flutter_clean_architecture/core/environments/environment.dart';
import 'package:flutter_clean_architecture/core/user_secure_storage.dart';

class ApiClient {
  final Dio dio;
  final UserSecureStorage _userSecureStorage;

  ApiClient({required this.dio, required UserSecureStorage userSecureStorage})
      : _userSecureStorage = userSecureStorage {
    dio.interceptors.add(ApiCustomInterceptor(_userSecureStorage));
    dio.options.baseUrl = Environment().config.apiUrl;
    dio.options.connectTimeout = const Duration(seconds: 15);
    dio.options.receiveTimeout = const Duration(seconds: 15);
    dio.options.sendTimeout = const Duration(seconds: 15);
    dio.options.responseType = ResponseType.json;
    dio.options.headers['accept'] = 'application/json';
  }

  Future<Response> get(String route) async {
    return dio.request(
      route,
      options: Options(method: 'GET'),
    );
  }

  Future<Response> post(String route, Map<String, dynamic> data) async {
    return dio.request(
      route,
      options: Options(method: 'POST'),
      data: jsonEncode(data),
    );
  }

  Future<Response> patch(String route, Map<String, dynamic> data) async {
    return dio.request(
      route,
      options: Options(method: 'PATCH'),
      data: jsonEncode(data),
    );
  }

  Future<Response> delete(String route) async {
    return dio.request(
      route,
      options: Options(method: 'DELETE'),
    );
  }
}
