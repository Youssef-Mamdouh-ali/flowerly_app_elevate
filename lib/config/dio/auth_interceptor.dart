import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flowerly_app_elevate/core/app_constants/api_keys.dart';
import 'package:injectable/injectable.dart';

import '../storage/token_storage.dart';

@injectable
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokenStorage);

  final TokenStorage _tokenStorage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    try {
      final token = await _tokenStorage.getToken();
      if (token != null && token.isNotEmpty) {
        options.headers[ApiKeys.authorization] = '${ApiKeys.bearer} $token';
      }
      handler.next(options);
    } catch (e) {
      handler.reject(DioException(requestOptions: options, error: e));
    }
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final sentToken = err.requestOptions.headers.containsKey(
      ApiKeys.authorization,
    );

    try {
      if (sentToken && err.response?.statusCode == HttpStatus.unauthorized) {
        await _tokenStorage.deleteToken();
      }
    } finally {
      handler.next(err);
    }
  }
}
