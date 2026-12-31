import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

abstract final class AppTheme {
  static const double _buttonHeight = 48;
  static const double _fieldRadius = 4;

  static ThemeData get light => ThemeData(
    fontFamily: AppTextStyles.fontFamily,
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryBase)
        .copyWith(
          primary: AppColors.primaryBase,
          onPrimary: Colors.white,
          surface: AppColors.whiteBase,
          onSurface: AppColors.blackBase,
          error: AppColors.error,
          outline: AppColors.gray,
        ),
    scaffoldBackgroundColor: AppColors.whiteBase,

    // AppBar
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.whiteBase,
      surfaceTintColor: Colors.transparent,
      foregroundColor: AppColors.blackBase,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleSpacing: 0,
      titleTextStyle: AppTextStyles.medium20.copyWith(
        color: AppColors.blackBase,
      ),
    ),

    // TextField
    inputDecorationTheme: InputDecorationTheme(
      floatingLabelBehavior: FloatingLabelBehavior.always,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      hintStyle: AppTextStyles.regular14.copyWith(color: AppColors.white70),
      labelStyle: const TextStyle(color: AppColors.gray),
      floatingLabelStyle: WidgetStateTextStyle.resolveWith(
        (states) => TextStyle(
          color: states.contains(WidgetState.error)
              ? AppColors.error
              : AppColors.gray,
        ),
      ),
      errorStyle: AppTextStyles.regular12.copyWith(color: AppColors.error),
      enabledBorder: _border(AppColors.gray),
      focusedBorder: _border(AppColors.primaryBase),
      disabledBorder: _border(AppColors.white70),
      errorBorder: _border(AppColors.error),
      focusedErrorBorder: _border(AppColors.error),
    ),

    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryBase,
        foregroundColor: Colors.white,
        disabledBackgroundColor: AppColors.gray,
        disabledForegroundColor: Colors.white,
        elevation: 0,
        minimumSize: const Size(64, _buttonHeight),
        shape: const StadiumBorder(),
        textStyle: AppTextStyles.medium16,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.gray,
        side: const BorderSide(color: AppColors.gray),
        minimumSize: const Size(64, _buttonHeight),
        shape: const StadiumBorder(),
        textStyle: AppTextStyles.medium16,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryBase,
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        textStyle: AppTextStyles.medium16.copyWith(
          decoration: TextDecoration.underline,
          decorationColor: AppColors.primaryBase,
        ),
      ),
    ),
  );

  static OutlineInputBorder _border(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(_fieldRadius),
    borderSide: BorderSide(color: color),
  );
}
