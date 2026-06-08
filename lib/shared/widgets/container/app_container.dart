import 'package:flutter/material.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class AppContainer extends StatelessWidget {
  final Widget child;
  final Color? color;
  final double? borderRadius;
  final EdgeInsetsGeometry? padding;
  final List<BoxShadow>? boxShadow;
  final Border? border;
  final double? width;
  final double? height;

  const AppContainer({
    super.key,
    required this.child,
    this.color,
    this.borderRadius,
    this.padding,
    this.boxShadow,
    this.border,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      height: height,
      padding: padding ?? AppSizes.paddingSymmetric(h: 4, v: 1.8),
      decoration: BoxDecoration(
        color: color ?? AppColors.offWhite,
        borderRadius: BorderRadius.circular(borderRadius ?? AppSizes.radius(3)),
        boxShadow: boxShadow,
        border: border,
      ),
      child: child,
    );
  }
}
