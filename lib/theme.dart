import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const cream = Color(0xFFFDF6EE);
  static const blush = Color(0xFFF2C4B2);
  static const rose = Color(0xFFD98B78);
  static const mauve = Color(0xFFC27B8A);
  static const dustySage = Color(0xFFA8B8A0);
  static const warmTan = Color(0xFFC9A882);
  static const cocoa = Color(0xFF7A5C4F);
  static const dark = Color(0xFF3E2A24);
  static const white = Color(0xFFFFFDF9);
  static const lightPink = Color(0xFFFAE8E0);
  static const yarnYellow = Color(0xFFF0D9A0);
}

ThemeData appTheme() {
  return ThemeData(
    scaffoldBackgroundColor: AppColors.cream,
    colorScheme: ColorScheme.light(
      primary: AppColors.mauve,
      secondary: AppColors.rose,
      surface: AppColors.white,
    ),
    textTheme: GoogleFonts.latoTextTheme().copyWith(
      displayLarge: GoogleFonts.playfairDisplay(
        fontSize: 36, fontWeight: FontWeight.w600, color: AppColors.cocoa,
      ),
      displayMedium: GoogleFonts.playfairDisplay(
        fontSize: 28, fontWeight: FontWeight.w600, color: AppColors.cocoa,
      ),
      displaySmall: GoogleFonts.playfairDisplay(
        fontSize: 22, fontWeight: FontWeight.w400, color: AppColors.cocoa,
      ),
      headlineMedium: GoogleFonts.playfairDisplay(
        fontSize: 18, fontWeight: FontWeight.w600, color: AppColors.cocoa,
      ),
      bodyLarge: GoogleFonts.lato(
        fontSize: 16, color: AppColors.dark,
      ),
      bodyMedium: GoogleFonts.lato(
        fontSize: 14, color: AppColors.warmTan,
      ),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.cream,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.playfairDisplay(
        fontSize: 22, fontWeight: FontWeight.w600, color: AppColors.cocoa,
      ),
      iconTheme: IconThemeData(color: AppColors.cocoa),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.mauve,
        foregroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        padding: EdgeInsets.symmetric(horizontal: 32, vertical: 14),
        textStyle: GoogleFonts.lato(fontSize: 15, fontWeight: FontWeight.w700),
      ),
    ),
    useMaterial3: true,
  );
}
