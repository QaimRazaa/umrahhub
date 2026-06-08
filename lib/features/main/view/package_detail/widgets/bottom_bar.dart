import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/button/elevated_button.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class PackageDetailBottomBar extends StatelessWidget {
  final String price;
  final VoidCallback onCustomize;
  final String buttonText;

  const PackageDetailBottomBar({
    super.key,
    required this.price,
    required this.onCustomize,
    this.buttonText = 'Customize this Package',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSizes.paddingSymmetric(h: 8, v: 1.5),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.darkBlue)),
      ),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              AppText(
                'Starts From',
                style: AppTextStyles.caption,
                color: AppColors.grey,
              ),
              AppText(
                price,
                style: AppTextStyles.subheading.copyWith(
                  fontSize: AppSizes.font(18),
                ),
                color: AppColors.darkBlue,
              ),
              AppText(
                'per person',
                style: AppTextStyles.caption,
                color: AppColors.grey,
              ),
            ],
          ),
          const Spacer(),
          CustomElevatedButton(
            text: buttonText,
            textStyle: AppTextStyles.lightText.copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
            backgroundColor: AppColors.darkBlue,
            textColor: AppColors.white,
            borderRadius: 3,
            onPressed: onCustomize,
          ),
        ],
      ),
    );
  }
}
