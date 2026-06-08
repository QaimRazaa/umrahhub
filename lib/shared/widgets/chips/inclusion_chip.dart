import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class InclusionChip extends StatelessWidget {
  final String label;
  final IconData? icon;

  const InclusionChip({super.key, required this.label, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSizes.paddingSymmetric(h: 2, v: 1),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radius(2)),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(15),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon ?? Icons.check,
            color: AppColors.darkBlue,
            size: AppSizes.icon(2),
          ),
          SizedBox(width: AppSizes.width(1)),
          AppText(
            label,
            style: AppTextStyles.bodySmall,
            color: AppColors.darkBlue,
          ),
        ],
      ),
    );
  }
}
