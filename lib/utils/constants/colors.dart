import 'package:flutter/material.dart';

class AppColors {
  static const Color darkBlue = Color(0xFF0C2C42);
  static const Color gold = Color(0xFFE3A53E);
  static const Color green = Color(0xFF006D60);
  static const Color textFieldFill = Color(0x0DFFFFFF);
  static const Color textFieldBorder = Color(0x1FFFFFFF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xffF5F6F7);
  static const Color black = Color(0xFF000000);
  static const Color grey = Color(0xFF979797);
  static const Color textDark = Color(0xFF212121);
  static const Color searchBarFill = Color(0xFF171717);
  static const Color searchBarBorder = Color(0x408C8C8C); // 8C8C8C at 25%
  static const Color searchBarOverlay = Color(0x1AFFFFFF); // 26% white
  static const Color lightGrey = Color(0xFFF5F5F5);
  static const Color backgroundColor = Color(0xffF2F2F2);

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0x4D000000), // black 77
      Color(0x99000000), // black 153
    ],
  );
}
