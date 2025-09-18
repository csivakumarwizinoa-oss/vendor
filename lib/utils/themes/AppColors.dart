import 'package:flutter/material.dart';

class AppColors {
  static const Color start = Color(0xFFC7102E);
  static const Color middle = Color(0xFFE62746);
  static const Color end = Color(0xFFFF3152);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [start, middle, end],
    stops: [0.1707, 0.6937, 1.0],
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
  );

  static const Color textPrimary = Colors.black87;
  static const Color textSecondary = Colors.black54;
}

class AppTextStyles {
  static const TextStyle heading = TextStyle(
    fontSize: 22,
    fontFamily: 'poppins-bold',
    color: AppColors.textPrimary,
  );

  static const TextStyle subHeading = TextStyle(
    fontSize: 18,
    fontFamily: 'poppins-semi-bold',
    color: AppColors.textPrimary,
  );

  static const TextStyle body = TextStyle(
    fontSize: 16,
    color: AppColors.textSecondary,
  );
}
