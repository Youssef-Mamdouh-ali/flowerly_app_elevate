import 'package:easy_localization/easy_localization.dart';
import 'package:flowerly_app_elevate/generated/locale_keys.g.dart';

abstract final class AppValidator {

  static final RegExp _email = RegExp(r'^[\w.+-]+@([\w-]+\.)+[a-zA-Z]{2,}$');
  static final RegExp _password = RegExp(
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[#?!@$%^&*-]).{8,}$',
  );
  static final RegExp _phone = RegExp(r'^(\+20|0)1[0125]\d{8}$');

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return LocaleKeys.validation_email_required.tr();
    if (!_email.hasMatch(text)) return LocaleKeys.validation_invalid_email.tr();
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.validation_password_required.tr();
    }
    if (!_password.hasMatch(value)) {
      return LocaleKeys.validation_invalid_password.tr();
    }
    return null;
  }

  static String? loginPassword(String? value) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.validation_password_required.tr();
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return LocaleKeys.validation_confirm_password_required.tr();
    }
    if (value != password) {
      return LocaleKeys.validation_passwords_do_not_match.tr();
    }
    return null;
  }

  static String? name(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return LocaleKeys.validation_name_required.tr();
    if (text.length < 2) return LocaleKeys.validation_invalid_name.tr();
    return null;
  }

  static String? phone(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return LocaleKeys.validation_phone_required.tr();
    if (!_phone.hasMatch(text)) return LocaleKeys.validation_invalid_phone.tr();
    return null;
  }

  static String toInternationalPhone(String value) {
    final text = value.trim();
    return text.startsWith('0') ? '+2$text' : text;
  }
}
