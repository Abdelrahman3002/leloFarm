import 'package:flutter/material.dart';

/// Reusable text styles tuned for a 6-year-old audience (large, rounded).
class AppTextStyles {
  AppTextStyles._();

  static const String arabicFont = 'BalooBhaijaan2';

  static const TextStyle gameTitle = TextStyle(
    fontFamily: arabicFont,
    fontSize: 40,
    fontWeight: FontWeight.w700,
    color: Color(0xFF8D6E63),
    letterSpacing: 1.0,
  );

  static const TextStyle instruction = TextStyle(
    fontFamily: arabicFont,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    color: Color(0xFF8D6E63),
  );

  static const TextStyle stageNumber = TextStyle(
    fontFamily: arabicFont,
    fontSize: 48,
    fontWeight: FontWeight.w700,
    color: Color(0xFF8D6E63),
  );
}