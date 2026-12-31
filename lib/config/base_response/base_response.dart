import 'package:dio/dio.dart';
import 'package:flowerly_app_elevate/core/app_constants/api_keys.dart';
import 'package:flowerly_app_elevate/core/app_constants/strings/error_strings.dart';

sealed class BaseResponse<T> {}

class SuccessBaseResponse<T> extends BaseResponse<T> {
  final T data;

  SuccessBaseResponse(this.data);
}

class ErrorBaseResponse<T> extends BaseResponse<T> {
  final String message;

  ErrorBaseResponse(this.message);

  ErrorBaseResponse.fromError(Object? error)
    : message = error == null
          ? ErrorStrings.somethingWentWrong
          : _getErrorMsg(error);

  static String _getErrorMsg(Object error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.transformTimeout:
          return ErrorStrings.timeout;
        case DioExceptionType.connectionError:
          return ErrorStrings.noInternet;
        case DioExceptionType.badCertificate:
          return ErrorStrings.badCertificate;
        case DioExceptionType.cancel:
          return ErrorStrings.requestCancelled;
        case DioExceptionType.badResponse:
          return _extractServerMessage(error.response?.data) ??
              ErrorStrings.somethingWentWrong;
        case DioExceptionType.unknown:
          return ErrorStrings.unexpectedError;
      }
    }
    return ErrorStrings.somethingWentWrong;
  }

  /// السيرفر بيرجع الخطأ في "error"، و "message" احتياطي.
  static String? _extractServerMessage(dynamic data) {
    if (data is! Map<String, dynamic>) return null;
    final message = data[ApiKeys.error] ?? data[ApiKeys.message];
    return message is String ? message : null;
  }
}
