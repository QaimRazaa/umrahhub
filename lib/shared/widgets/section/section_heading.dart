import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final String? actionText;
  final VoidCallback? onActionTap;

  const SectionHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.actionText,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                title,
                style: AppTextStyles.subheading,
                color: AppColors.darkBlue,
              ),
              if (subtitle != null) ...[
                SizedBox(height: AppSizes.height(0.3)),
                AppText(
                  subtitle!,
                  style: AppTextStyles.bodySmall,
                  color: AppColors.grey,
                ),
              ],
            ],
          ),
        ),
        if (actionText != null)
          GestureDetector(
            onTap: onActionTap,
            child: Row(
              children: [
                AppText(
                  actionText!,
                  style: AppTextStyles.body,
                  color: AppColors.darkBlue,
                ),
                SizedBox(width: AppSizes.width(1)),
                Icon(
                  Icons.chevron_right,
                  color: AppColors.darkBlue,
                  size: AppSizes.icon(2.5),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
