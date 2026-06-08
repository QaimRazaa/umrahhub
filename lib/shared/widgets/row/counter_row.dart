import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/button/counter_button.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class CounterRow extends StatelessWidget {
  final String label;
  final String? sublabel;
  final int count;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  const CounterRow({
    super.key,
    required this.label,
    required this.count,
    required this.onDecrement,
    required this.onIncrement,
    this.sublabel,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSizes.paddingOnly(top: 1, bottom: 1),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                label,
                style: AppTextStyles.bodyMedium,
                color: AppColors.darkBlue,
              ),
              if (sublabel != null)
                AppText(
                  sublabel!,
                  style: AppTextStyles.caption,
                  color: AppColors.grey,
                ),
            ],
          ),
          Row(
            children: [
              CounterButton(icon: Icons.remove, onTap: onDecrement),
              SizedBox(width: AppSizes.width(4)),
              AppText(
                count.toString(),
                style: AppTextStyles.subheading,
                color: AppColors.darkBlue,
              ),
              SizedBox(width: AppSizes.width(4)),
              CounterButton(icon: Icons.add, onTap: onIncrement),
            ],
          ),
        ],
      ),
    );
  }
}
