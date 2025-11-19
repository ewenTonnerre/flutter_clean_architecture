import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:flutter_clean_architecture/core/api/api_headers.dart';
import 'package:flutter_clean_architecture/core/user_secure_storage.dart';

class ApiCustomInterceptor extends InterceptorsWrapper {
  final UserSecureStorage _userSecureStorage;
  ApiCustomInterceptor(this._userSecureStorage);

  @override
  void onRequest(
      RequestOptions options, RequestInterceptorHandler handler) async {
    options.headers.addAll(headers(await _userSecureStorage.getToken()));
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 500) {
      Logger().e("Erreur inconnue : ${err.response?.data}");
    }

    // Transformer l'erreur en exception personnalisée
    handler.reject(DioException(
      requestOptions: err.requestOptions,
      response: err.response,
      type: DioExceptionType.badResponse,
      error: _mapErrorMessage(err.response?.statusCode),
    ));
  }

  // Fonction pour associer un message d'erreur à chaque code HTTP
  String _mapErrorMessage(int? statusCode) {
    switch (statusCode) {
      case 400:
        return "invalidRequest";
      case 401:
        return "authRequired";
      case 403:
        return "forbidden";
      case 404:
        return "notFound";
      case 429:
        return "tooManyRequests";
      default:
        return "unknownError";
    }
  }
}
