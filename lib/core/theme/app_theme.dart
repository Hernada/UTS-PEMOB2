import 'package:flutter/material.dart';

class AppColors {
  // Palet dasar
  static const black = Color(0xFF000000);
  static const white = Color(0xFFFFFFFF);
  static const darkGray = Color(0xFF222831);
  static const darkGrayDua = Color(0xFF353F4E);
  static const mediumGray = Color(0xFF393E46);
  static const lightGray = Color(0xFF6F6F6F);
  static const sage = Color(0xFF948979);
  static const beige = Color(0xFFDFD0B8);
  static const whiteTransparent = Color(0x33FFFFFF);

  // Peran warna di aplikasi
  static const background = darkGray;
  static const surface = darkGrayDua;
  static const primary = beige;
  static const onPrimary = darkGray;
  static const secondary = sage;
  static const textPrimary = beige;
  static const textSecondary = sage;
  static const star = beige;

  // Warna dasar cover kartu
  static const coverColors = [darkGrayDua, mediumGray, lightGray, sage];
}

class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
}

class AppTheme {
  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      secondary: AppColors.secondary,
      surface: AppColors.surface,
    ),
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        color: AppColors.textPrimary,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
      bodyMedium: TextStyle(fontSize: 13, color: AppColors.textSecondary),
    ),
  );
}
