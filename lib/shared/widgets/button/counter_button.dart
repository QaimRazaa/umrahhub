import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class CounterButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const CounterButton({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AppContainer(
        width: AppSizes.width(8),
        height: AppSizes.width(8),
        padding: EdgeInsets.zero,
        child: Center(
          child: Icon(icon, color: AppColors.darkBlue, size: AppSizes.icon(2)),
        ),
      ),
    );
  }
}
