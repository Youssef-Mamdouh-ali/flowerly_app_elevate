import '../app_constants/strings/validation_strings.dart';

class AppValidator {
  AppValidator._();

  static final RegExp _email = RegExp(r'^[\w.+-]+@([\w-]+\.)+[a-zA-Z]{2,}$');

  static final RegExp _password = RegExp(
    r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[#?!@$%^&*-]).{8,}$',
  );

  static final RegExp _phone = RegExp(r'^(\+20|0)1[0125]\d{8}$');

  static String? email(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return ValidationStrings.emailRequired;
    if (!_email.hasMatch(text)) return ValidationStrings.invalidEmail;
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationStrings.passwordRequired;
    }
    if (!_password.hasMatch(value)) {
      return ValidationStrings.invalidPassword;
    }
    return null;
  }

  static String? loginPassword(String? value) {
    if (value == null || value.isEmpty) {
      return ValidationStrings.passwordRequired;
    }
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return ValidationStrings.confirmPasswordRequired;
    }
    if (value != password) {
      return ValidationStrings.passwordsDoNotMatch;
    }
    return null;
  }

  static String? name(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return ValidationStrings.nameRequired;
    if (text.length < 2) return ValidationStrings.invalidName;
    return null;
  }

  static String? phone(String? value) {
    final text = value?.trim() ?? '';
    if (text.isEmpty) return ValidationStrings.phoneRequired;
    if (!_phone.hasMatch(text)) return ValidationStrings.invalidPhone;
    return null;
  }

  static String toInternationalPhone(String value) {
    final text = value.trim();
    return text.startsWith('0') ? '+2$text' : text;
  }
}
