import 'package:flutter/material.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class AppTextStyles {
  static const String _openSans = 'OpenSans';
  static const String _cinzel = 'Cinzel';

  static TextStyle heading = TextStyle(
    fontFamily: _openSans,
    fontWeight: FontWeight.w700,
    fontSize: AppSizes.font(24),
    height: 30 / 24,
    letterSpacing: 0.5,
    color: AppColors.darkBlue,
  );

  static TextStyle subheading = TextStyle(
    fontFamily: _openSans,
    fontWeight: FontWeight.w700,
    fontSize: AppSizes.font(18),
    height: 28 / 18,
    letterSpacing: 0.5,
    color: AppColors.darkBlue,
  );

  static TextStyle heroTitle = TextStyle(
    fontFamily: _cinzel,
    fontWeight: FontWeight.w700,
    fontSize: AppSizes.font(34),
    color: AppColors.white,
    letterSpacing: 1.5,
  );

  static TextStyle heroSubtitle = TextStyle(
    fontFamily: _openSans,
    fontStyle: FontStyle.italic,
    fontSize: AppSizes.font(17),
    color: AppColors.white,
  );

  static TextStyle lightText = TextStyle(
    fontFamily: _openSans,
    fontWeight: FontWeight.w400,
    fontSize: AppSizes.font(14),
    height: 20 / 14,
    color: AppColors.grey,
  );

  static TextStyle body = TextStyle(
    fontFamily: _openSans,
    fontWeight: FontWeight.w400,
    fontSize: AppSizes.font(14),
    color: AppColors.textDark,
  );

  static TextStyle bodySmall = TextStyle(
    fontFamily: _openSans,
    fontWeight: FontWeight.w400,
    fontSize: AppSizes.font(12),
    color: AppColors.textDark,
  );

  static TextStyle bodyMedium = TextStyle(
    fontFamily: _openSans,
    fontWeight: FontWeight.w400,
    fontSize: AppSizes.font(15),
    color: AppColors.textDark,
  );

  static TextStyle caption = TextStyle(
    fontFamily: _openSans,
    fontWeight: FontWeight.w400,
    fontSize: AppSizes.font(12),
    height: 16 / 12,
    color: const Color(0xFF979797),
  );
}
