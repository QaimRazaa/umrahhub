import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:umrahhub/core/routes/app_routes.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/bottom_bar.dart';
import 'package:umrahhub/features/main/view/personal_information/widgets/personal_information_form.dart';
import 'package:umrahhub/shared/widgets/appbar/appbar.dart';
import 'package:umrahhub/shared/widgets/card/package_review_card.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/shared/widgets/textfield/textfield.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/images.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class PersonalInformationScreen extends StatelessWidget {
  const PersonalInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: PackageDetailBottomBar(
        price: '\$2,400',
        buttonText: 'Proceed to Payment',
        onCustomize: () {
          context.push(AppRoutes.checkout);
        },
      ),
      backgroundColor: AppColors.offWhite,
      appBar: const AppAppBar(title: 'Book your journey'),
      body: SingleChildScrollView(
        padding: AppSizes.paddingAll(4),
        child: Column(
          children: [
            PackageReviewCard(
              imagePath: AppImages.kabbah,
              title: 'Royal Umrah Experience',
              persons: '1 person',
              dateRange: 'Apr 15 2026 - 17 Apr 2026',
              hotels: 'Makkah 1N · Madinah 1N',
              departure:
                  'Departure from Karachi, Jinnah International Airport (KHI)',
              onTap: () {},
            ),
            SizedBox(height: AppSizes.height(2)),
            PersonalInfoForm(),
            SizedBox(height: AppSizes.height(2)),

            // Special Requirements
            AppContainer(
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
                  Row(
                    children: [
                      AppText(
                        'Special Requirements',
                        style: AppTextStyles.body,
                        color: AppColors.darkBlue,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(width: AppSizes.width(2)),
                      AppText(
                        '(Optional)',
                        style: AppTextStyles.bodySmall,
                        color: AppColors.grey,
                      ),
                    ],
                  ),
                  SizedBox(height: AppSizes.height(2)),
                  AppText(
                    'Dietary / Medical / Accessibility Needs',
                    style: AppTextStyles.bodySmall,
                    color: AppColors.darkBlue,
                  ),
                  SizedBox(height: AppSizes.height(1.5)),
                  CustomTextField(
                    hintText:
                        'Please describe any special requirements, dietary restrictions, or any conditions we should be aware of...',
                    maxLines: 2,
                    fillColor: AppColors.offWhite,
                    borderColor: Colors.transparent,
                    focusedBorderColor: AppColors.darkBlue,
                    borderRadius: AppSizes.radius(3),
                  ),
                ],
              ),
            ),

            SizedBox(height: AppSizes.height(2)),

            // Confirmation
            AppContainer(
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
              child: Row(
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    color: AppColors.darkBlue,
                    size: AppSizes.icon(2.5),
                  ),
                  SizedBox(width: AppSizes.width(3)),
                  Expanded(
                    child: AppText(
                      'I confirm all female pilgrims in this booking meet the current Saudi Arabia Umrah requirements.',
                      style: AppTextStyles.bodySmall,
                      color: AppColors.textDark,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
