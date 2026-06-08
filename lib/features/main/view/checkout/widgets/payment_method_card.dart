import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/shared/widgets/textfield/textfield.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class PaymentMethodCard extends StatelessWidget {
  const PaymentMethodCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      color: AppColors.white,
      borderRadius: AppSizes.radius(4),
      padding: AppSizes.paddingAll(4),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withAlpha(15),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'Payment Method',
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
            color: AppColors.darkBlue,
          ),
          SizedBox(height: AppSizes.height(2)),
          AppText(
            'Cardholder Name',
            style: AppTextStyles.bodySmall,
            color: AppColors.textDark,
          ),
          SizedBox(height: AppSizes.height(0.8)),
          CustomTextField(
            hintText: 'Ahmed Al-Rashid',
            fillColor: AppColors.offWhite,
            borderColor: Colors.transparent,
            focusedBorderColor: AppColors.darkBlue,
            borderRadius: AppSizes.radius(3),
          ),
          SizedBox(height: AppSizes.height(1.5)),
          AppText(
            'Card Number',
            style: AppTextStyles.bodySmall,
            color: AppColors.textDark,
          ),
          SizedBox(height: AppSizes.height(0.8)),
          CustomTextField(
            hintText: '1234  5678  9012  3456',
            keyboardType: TextInputType.number,
            fillColor: AppColors.offWhite,
            borderColor: Colors.transparent,
            focusedBorderColor: AppColors.darkBlue,
            borderRadius: AppSizes.radius(3),
          ),
          SizedBox(height: AppSizes.height(1.5)),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      'Expiry Date',
                      style: AppTextStyles.bodySmall,
                      color: AppColors.textDark,
                    ),
                    SizedBox(height: AppSizes.height(0.8)),
                    CustomTextField(
                      hintText: 'MM / YY',
                      keyboardType: TextInputType.number,
                      fillColor: AppColors.offWhite,
                      borderColor: Colors.transparent,
                      focusedBorderColor: AppColors.darkBlue,
                      borderRadius: AppSizes.radius(3),
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSizes.width(3)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      'CVV',
                      style: AppTextStyles.bodySmall,
                      color: AppColors.textDark,
                    ),
                    SizedBox(height: AppSizes.height(0.8)),
                    CustomTextField(
                      hintText: '•••',
                      obscureText: true,
                      keyboardType: TextInputType.number,
                      fillColor: AppColors.offWhite,
                      borderColor: Colors.transparent,
                      focusedBorderColor: AppColors.darkBlue,
                      borderRadius: AppSizes.radius(3),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
