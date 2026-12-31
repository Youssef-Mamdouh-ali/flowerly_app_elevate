import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flowerly_app_elevate/core/app_constants/api_keys.dart';
import 'package:flowerly_app_elevate/generated/locale_keys.g.dart';

sealed class BaseResponse<T> {}

final class SuccessBaseResponse<T> extends BaseResponse<T> {
  final T data;

  SuccessBaseResponse(this.data);
}

final class ErrorBaseResponse<T> extends BaseResponse<T> {
  final String message;

  ErrorBaseResponse(this.message);

  ErrorBaseResponse.fromError(Object? error)
    : message = error == null
          ? LocaleKeys.errors_something_went_wrong.tr()
          : _getErrorMsg(error);

  static String _getErrorMsg(Object error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
        case DioExceptionType.transformTimeout:
          return LocaleKeys.errors_timeout.tr();
        case DioExceptionType.connectionError:
          return LocaleKeys.errors_no_internet.tr();
        case DioExceptionType.badCertificate:
          return LocaleKeys.errors_bad_certificate.tr();
        case DioExceptionType.cancel:
          return LocaleKeys.errors_request_cancelled.tr();
        case DioExceptionType.badResponse:
          return _extractServerMessage(error.response?.data) ??
              LocaleKeys.errors_something_went_wrong.tr();
        case DioExceptionType.unknown:
          return LocaleKeys.errors_unexpected.tr();
      }
    }
    return LocaleKeys.errors_something_went_wrong.tr();
  }

  static String? _extractServerMessage(dynamic data) {
    if (data is! Map<String, dynamic>) return null;
    final message = data[ApiKeys.error] ?? data[ApiKeys.message];
    return message is String ? message : null;
  }
}
