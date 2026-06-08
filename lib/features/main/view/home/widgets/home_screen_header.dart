import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/images.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class HomeScreenHeader extends StatelessWidget {
  const HomeScreenHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image
        SizedBox(
          width: double.infinity,
          height: AppSizes.height(40),
          child: Image.asset(AppImages.kabbah, fit: BoxFit.cover),
        ),

        // Dark overlay
        Container(
          width: double.infinity,
          height: AppSizes.height(40),
          decoration: BoxDecoration(gradient: AppColors.headerGradient),
        ),

        // Content
        SizedBox(
          height: AppSizes.height(40),
          child: SafeArea(
            child: Padding(
              padding: AppSizes.paddingSymmetric(h: 3, v: 1),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Top row: logo + bell
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(
                        AppImages.arabicCanvas,
                        height: AppSizes.height(8),
                      ),
                      SvgPicture.asset(
                        AppImages.bellIcon,
                        height: AppSizes.height(5),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Hero text
                  Center(
                    child: AppText(
                      'Plan Your Umrah',
                      style: AppTextStyles.heroTitle,
                    ),
                  ),
                  SizedBox(height: AppSizes.height(0.5)),
                  AppText(
                    'Journey Begins Here ..',
                    style: AppTextStyles.heroSubtitle,
                  ),
                  SizedBox(height: AppSizes.height(2.5)),

                  // ClipRRect(
                  //   borderRadius: BorderRadius.circular(11),
                  //   child: BackdropFilter(
                  //     filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  //     child: CustomTextField(
                  //       hintText: 'Search packages, destinations...',
                  //       fillColor: Color(0x408C8C8C),
                  //       borderColor: AppColors.searchBarBorder,
                  //       focusedBorderColor: AppColors.gold,
                  //       borderRadius: 25,
                  //       hintTextStyle: AppTextStyles.body.copyWith(
                  //         color: AppColors.white,
                  //         fontSize: AppSizes.font(12),
                  //         fontWeight: FontWeight.w500,
                  //       ),
                  //       prefixIcon: Icon(
                  //         Icons.search,
                  //         color: AppColors.white,
                  //         size: AppSizes.icon(3),
                  //       ),
                  //       prefixPadding: AppSizes.paddingOnly(
                  //         left: 3,
                  //         right: 1.5,
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  SizedBox(height: AppSizes.height(4)),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
