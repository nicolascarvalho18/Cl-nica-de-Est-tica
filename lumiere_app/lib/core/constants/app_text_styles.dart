import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Títulos: Cormorant Garamond (serifada, itálico)
  static TextStyle titleLarge = GoogleFonts.cormorantGaramond(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    fontStyle: FontStyle.italic,
    color: AppColors.darkBrown,
  );

  static TextStyle titleMedium = GoogleFonts.cormorantGaramond(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    fontStyle: FontStyle.italic,
    color: AppColors.darkBrown,
  );

  static TextStyle titleSmall = GoogleFonts.cormorantGaramond(
    fontSize: 20,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic,
    color: AppColors.darkBrown,
  );

  // Corpo: Jost (peso leve)
  static TextStyle bodyLarge = GoogleFonts.jost(
    fontSize: 18,
    fontWeight: FontWeight.w300,
    color: AppColors.darkBrown,
  );

  static TextStyle bodyMedium = GoogleFonts.jost(
    fontSize: 16,
    fontWeight: FontWeight.w300,
    color: AppColors.darkBrown,
  );

  static TextStyle bodySmall = GoogleFonts.jost(
    fontSize: 14,
    fontWeight: FontWeight.w300,
    color: AppColors.darkBrown,
  );

  static TextStyle button = GoogleFonts.jost(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    letterSpacing: 1.2,
    color: AppColors.offWhite,
  );

  static TextStyle testimonial = GoogleFonts.cormorantGaramond(
    fontSize: 22,
    fontStyle: FontStyle.italic,
    color: AppColors.pinkWarm,
  );
}
