import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class SelectableOptionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String badge;
  final bool isSelected;
  final VoidCallback onTap;
  final Color? badgeColor;

  const SelectableOptionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.isSelected,
    required this.onTap,
    this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: AppSizes.paddingSymmetric(h: 4, v: 2),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.darkBlue : AppColors.offWhite,
          borderRadius: BorderRadius.circular(AppSizes.radius(4)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  title,
                  style: AppTextStyles.body,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? AppColors.white : AppColors.darkBlue,
                ),
                SizedBox(height: AppSizes.height(0.3)),
                AppText(
                  subtitle,
                  style: AppTextStyles.caption,
                  color: isSelected
                      ? AppColors.white.withAlpha(180)
                      : AppColors.grey,
                ),
              ],
            ),
            AppText(
              badge,
              style: AppTextStyles.body,
              fontWeight: FontWeight.w700,
              color: badgeColor ?? AppColors.gold,
            ),
          ],
        ),
      ),
    );
  }
}
