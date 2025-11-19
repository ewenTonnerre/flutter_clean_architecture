import 'package:dio/dio.dart';
import 'package:flutter_clean_architecture/core/api/api_client.dart';
import 'package:flutter_clean_architecture/core/errors/exceptions.dart';
import 'package:flutter_clean_architecture/core/user_secure_storage.dart';
import 'package:flutter_clean_architecture/src/authentication/data/models/user_model.dart';

abstract class AuthRemoteDatasource {
  Future<UserModel> getUser();

  Future<UserModel> login({
    required String email,
    required String password,
  });

  Future<void> logout();
}

class AuthRemoteDatasourceImplementation implements AuthRemoteDatasource {
  final ApiClient _apiClient;
  final UserSecureStorage _userSecureStorage;

  AuthRemoteDatasourceImplementation(
      {required ApiClient apiClient,
      required UserSecureStorage userSecureStorage})
      : _apiClient = apiClient,
        _userSecureStorage = userSecureStorage;

  @override
  Future<UserModel> getUser() async {
    try {
      final response = await _apiClient.get('/user');
      return UserModel.fromMap(response.data);
    } on DioException catch (e) {
      throw ApiException(
        message: e.message ?? 'Unknown error',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiClient.post('/login', {
        'email': email,
        'password': password,
      });
      await _userSecureStorage.setToken(response.data['token']);
      return UserModel.fromMap(response.data['user']);
    } on DioException catch (e) {
      throw ApiException(
        message: e.message ?? 'Unknown error',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _apiClient.post('/logout', {});
      await _userSecureStorage.setToken(null);
    } on DioException catch (e) {
      throw ApiException(
        message: e.message ?? 'Unknown error',
        statusCode: e.response?.statusCode ?? 500,
      );
    }
  }
}
