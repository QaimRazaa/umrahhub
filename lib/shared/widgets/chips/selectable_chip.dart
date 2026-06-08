import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class SelectableChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const SelectableChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppSizes.paddingSymmetric(h: 3, v: 0.8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.darkBlue : AppColors.lightGrey,
          borderRadius: BorderRadius.circular(AppSizes.radius(2)),
          border: Border.all(
            color: isSelected ? AppColors.darkBlue : AppColors.lightGrey,
          ),
        ),
        child: AppText(
          label,
          style: AppTextStyles.bodySmall,
          color: isSelected ? AppColors.white : AppColors.textDark,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
    );
  }
}
