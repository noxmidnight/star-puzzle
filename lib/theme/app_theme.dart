import 'package:material_ui/material_ui.dart';

class AppColors {
  static const navy = Color(0xFF071428);
  static const navyDeep = Color(0xFF040B18);
  static const navyMid = Color(0xFF0C1E3A);
  static const star = Color(0xFFFFF4C8);
  static const accent = Color(0xFF6EC8FF);
  static const accentWarm = Color(0xFFFFD27A);
  static const glass = Color(0x22FFFFFF);
  static const glassBorder = Color(0x44FFFFFF);
  static const text = Color(0xFFF2F6FF);
  static const textMuted = Color(0xFF9AABB8);
}

ThemeData buildAppTheme() {
  final base = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.navyDeep,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      secondary: AppColors.accentWarm,
      surface: AppColors.navyMid,
      onPrimary: AppColors.navyDeep,
      onSurface: AppColors.text,
    ),
  );

  return base.copyWith(
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      foregroundColor: AppColors.text,
    ),
    textTheme: base.textTheme.apply(
      bodyColor: AppColors.text,
      displayColor: AppColors.text,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.navyMid,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: AppColors.navyMid,
      contentTextStyle: TextStyle(color: AppColors.text),
    ),
  );
}
