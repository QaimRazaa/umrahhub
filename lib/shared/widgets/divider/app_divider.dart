import 'package:flutter/material.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class AppDivider extends StatelessWidget {
  final Color? color;
  final double? height;

  const AppDivider({super.key, this.color, this.height});

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: color ?? AppColors.grey.withAlpha(40),
      height: height ?? AppSizes.height(1),
    );
  }
}
