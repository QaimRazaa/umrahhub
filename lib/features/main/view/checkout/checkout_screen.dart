import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:umrahhub/core/routes/app_routes.dart';
import 'package:umrahhub/features/main/view/checkout/widgets/order_summary_card.dart';
import 'package:umrahhub/features/main/view/checkout/widgets/payment_method_card.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/bottom_bar.dart';
import 'package:umrahhub/shared/widgets/appbar/appbar.dart';
import 'package:umrahhub/shared/widgets/card/package_review_card.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/images.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: PackageDetailBottomBar(
        price: '\$2,400',
        buttonText: 'Proceed to Payment',
        onCustomize: () {
          context.push(AppRoutes.personalInformation);
        },
      ),
      backgroundColor: AppColors.offWhite,
      appBar: const AppAppBar(title: 'Book your journey'),
      body: SingleChildScrollView(
        padding: AppSizes.paddingAll(4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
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
            AppText(
              'Payment Information',
              style: AppTextStyles.subheading,
              color: AppColors.darkBlue,
            ),
            SizedBox(height: AppSizes.height(2)),
            OrderSummaryCard(
              total: '\$4,499',
              items: const [
                OrderSummaryItem(
                  label: 'Royal Umrah Experience × 2 adults',
                  value: '\$4,998',
                ),
                OrderSummaryItem(
                  label: 'Visa & Documentation',
                  value: 'Included',
                  isBold: true,
                ),
                OrderSummaryItem(
                  label: 'Flights (LHR → JED)',
                  value: 'Included',
                  isBold: true,
                ),
                OrderSummaryItem(
                  label: '5-Star Hotels (14 nights)',
                  value: 'Included',
                  isBold: true,
                ),
                OrderSummaryItem(
                  label: 'Early Bird Discount (10%)',
                  value: '-\$499',
                  isDiscount: true,
                ),
              ],
            ),
            SizedBox(height: AppSizes.height(2)),
            const PaymentMethodCard(),
            SizedBox(height: AppSizes.height(2)),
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
                    child: RichText(
                      text: TextSpan(
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.grey,
                        ),
                        children: [
                          const TextSpan(text: 'I agree to the '),
                          TextSpan(
                            text: 'Terms & Conditions',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.darkBlue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const TextSpan(text: ' and '),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: AppTextStyles.bodySmall.copyWith(
                              color: AppColors.darkBlue,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const TextSpan(
                            text:
                                '. I confirm all pilgrim details are accurate and valid.',
                          ),
                        ],
                      ),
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
