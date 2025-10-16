import 'package:flutter/material.dart';
import 'package:lyqx_store/data/enums/font_family_type.dart';

class DefaultThemeConfig {
  static ThemeData get defaultTheme {
    return ThemeData(
      fontFamily: FontFamilyType.urbanist.name,
      useMaterial3: true,
      textTheme: TextTheme(
        // Display text
        displayLarge: const TextStyle(
          fontSize: 32,
          height: 40.3 / 32,
          fontWeight: FontWeight.w600,
          letterSpacing: 0,
          color: Colors.white,
        ),
        displayMedium: TextStyle(
          fontSize: 28,
          height: 35.3 / 28,
          fontWeight: FontWeight.lerp(FontWeight.w400, FontWeight.w500, 0.5),
          letterSpacing: 0,
          color: Colors.white,
        ),

        // Headline text
        headlineMedium: TextStyle(
          fontSize: 22,
          height: 27.7 / 22,
          fontWeight: FontWeight.lerp(FontWeight.w400, FontWeight.w500, 0.5),
          letterSpacing: 0,
          color: Colors.white,
        ),
        headlineSmall: TextStyle(
          fontSize: 19,
          height: 23.9 / 19,
          fontWeight: FontWeight.lerp(FontWeight.w500, FontWeight.w600, 0.5),
          letterSpacing: 0,
          color: Colors.white,
        ),

        // Title text
        titleLarge: TextStyle(
          fontSize: 18,
          height: 22.7 / 18,
          fontWeight: FontWeight.lerp(FontWeight.w400, FontWeight.w500, 0.5),
          letterSpacing: 0,
          color: Colors.white,
        ),
        titleMedium: TextStyle(
          fontSize: 17,
          height: 21.4 / 17,
          fontWeight: FontWeight.lerp(FontWeight.w500, FontWeight.w600, 0.5),
          letterSpacing: 0,
          color: Colors.white,
        ),
        titleSmall: const TextStyle(
          fontSize: 16,
          height: 20.2 / 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0,
          color: Colors.white,
        ),

        // Body text
        bodyLarge: TextStyle(
          fontSize: 15,
          height: 18.9 / 15,
          fontWeight: FontWeight.lerp(FontWeight.w400, FontWeight.w500, 0.5),
          letterSpacing: 0,
          color: Colors.white,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          height: 17.6 / 15,
          fontWeight: FontWeight.lerp(FontWeight.w400, FontWeight.w500, 0.5),
          letterSpacing: 0,
          color: Colors.white,
        ),
        bodySmall: const TextStyle(
          fontSize: 13,
          height: 16.4 / 13,
          fontWeight: FontWeight.w500,
          letterSpacing: 0,
          color: Colors.white,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        dragHandleColor: Color(0x2972767A),
      ),
    );
  }

  ColorScheme colors(BuildContext context) => Theme.of(context).colorScheme;
}
