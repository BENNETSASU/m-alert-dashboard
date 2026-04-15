// lib/core/theme.dart
import 'package:flutter/material.dart';

class AppColors {
  static const primary = Color(0xFF0077B6);
  static const primaryLight = Color(0xFF90E0EF);
  static const primaryDark = Color(0xFF023E8A);
  static const danger = Color(0xFFD90429);
  static const dangerLight = Color(0xFFFFE0E6);
  static const success = Color(0xFF2D9B6F);
  static const successLight = Color(0xFFE6F7F1);
  static const warning = Color(0xFFE08C00);
  static const warningLight = Color(0xFFFFF4E0);
  static const info = Color(0xFF0077B6);
  static const infoLight = Color(0xFFE0F4FF);

  static const slate900 = Color(0xFF0F172A);
  static const slate800 = Color(0xFF1E293B);
  static const slate700 = Color(0xFF334155);
  static const slate600 = Color(0xFF475569);
  static const slate500 = Color(0xFF64748B);
  static const slate400 = Color(0xFF94A3B8);
  static const slate300 = Color(0xFFCBD5E1);
  static const slate200 = Color(0xFFE2E8F0);
  static const slate100 = Color(0xFFF1F5F9);
  static const slate50 = Color(0xFFF8FAFC);

  static const sidebarBg = Color(0xFF0F172A);
  static const sidebarActive = Color(0xFF0077B6);
  static const sidebarText = Color(0xFF94A3B8);
  static const sidebarTextActive = Color(0xFFFFFFFF);

  static const cardBg = Colors.white;
  static const pageBg = Color(0xFFF1F5F9);
  static const borderColor = Color(0xFFE2E8F0);
}

class AppTextStyles {
  static const headlineL = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: AppColors.slate900,
    letterSpacing: -0.5,
  );
  static const headlineM = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.slate900,
    letterSpacing: -0.3,
  );
  static const headlineS = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: AppColors.slate800,
  );
  static const bodyL = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.slate700,
  );
  static const bodyM = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.slate600,
  );
  static const bodyS = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.slate500,
  );
  static const label = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.slate500,
    letterSpacing: 0.8,
  );
  static const tableHeader = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.slate600,
    letterSpacing: 0.3,
  );
  static const tableCell = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.slate800,
  );
  static const sidebarItem = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.1,
  );
  static const brandTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w800,
    color: Colors.white,
    letterSpacing: 0.2,
  );
}

class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
  static const xxl = 48.0;
}

class AppRadius {
  static const sm = BorderRadius.all(Radius.circular(6));
  static const md = BorderRadius.all(Radius.circular(10));
  static const lg = BorderRadius.all(Radius.circular(14));
  static const xl = BorderRadius.all(Radius.circular(20));
  static const full = BorderRadius.all(Radius.circular(999));
}

class AppShadows {
  static const card = [
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
    BoxShadow(
      color: Color(0x06000000),
      blurRadius: 2,
      offset: Offset(0, 1),
    ),
  ];
  static const elevated = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 20,
      offset: Offset(0, 4),
    ),
  ];
}

class AppTheme {
  static ThemeData light = ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    scaffoldBackgroundColor: AppColors.pageBg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      error: AppColors.danger,
      surface: AppColors.cardBg,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.slate800,
      elevation: 0,
      scrolledUnderElevation: 1,
    ),
    // FIX: CardTheme → CardThemeData
    cardTheme: CardThemeData(
      color: AppColors.cardBg,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.md,
        side: const BorderSide(color: AppColors.borderColor, width: 1),
      ),
      margin: EdgeInsets.zero,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sm),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm + 2,
        ),
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primary,
        side: const BorderSide(color: AppColors.primary),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.sm),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm + 2,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.slate50,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm + 2,
      ),
      border: OutlineInputBorder(
        borderRadius: AppRadius.sm,
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.sm,
        borderSide: const BorderSide(color: AppColors.borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.sm,
        borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
      ),
      labelStyle: AppTextStyles.bodyM,
      hintStyle: AppTextStyles.bodyM.copyWith(color: AppColors.slate400),
    ),
    dividerTheme: const DividerThemeData(
      color: AppColors.borderColor,
      thickness: 1,
      space: 0,
    ),
    textTheme: const TextTheme(
      displayLarge: AppTextStyles.headlineL,
      headlineMedium: AppTextStyles.headlineM,
      titleLarge: AppTextStyles.headlineS,
      bodyLarge: AppTextStyles.bodyL,
      bodyMedium: AppTextStyles.bodyM,
      bodySmall: AppTextStyles.bodyS,
      labelSmall: AppTextStyles.label,
    ),
  );
}
