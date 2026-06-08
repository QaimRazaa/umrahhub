import 'package:flutter/widgets.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class OrderSummaryCard extends StatelessWidget {
  final List<OrderSummaryItem> items;
  final String total;
  const OrderSummaryCard({super.key, required this.items, required this.total});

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
            'Order Summary',
            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
            color: AppColors.darkBlue,
          ),
          SizedBox(height: AppSizes.height(2)),
          ...items.map(
            (item) => Padding(
              padding: EdgeInsets.only(bottom: AppSizes.height(1.5)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    item.label,
                    style: AppTextStyles.bodySmall,
                    color: AppColors.grey,
                  ),
                  AppText(
                    item.value,
                    style: AppTextStyles.bodySmall.copyWith(
                      fontWeight: item.isBold
                          ? FontWeight.w700
                          : FontWeight.w400,
                    ),
                    color: item.isDiscount
                        ? AppColors.grey
                        : AppColors.textDark,
                  ),
                ],
              ),
            ),
          ),
          AppContainer(
            color: AppColors.offWhite,
            padding: AppSizes.paddingSymmetric(h: 3, v: 1),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppText(
                      'Total',
                      style: AppTextStyles.body.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      color: AppColors.darkBlue,
                    ),
                    AppText(
                      total,
                      style: AppTextStyles.subheading.copyWith(
                        fontSize: AppSizes.font(20),
                      ),
                      color: AppColors.gold,
                    ),
                  ],
                ),
                SizedBox(height: AppSizes.height(0.5)),
                Align(
                  alignment: Alignment.centerRight,
                  child: AppText(
                    'All taxes & fees included',
                    style: AppTextStyles.bodySmall,
                    color: AppColors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class OrderSummaryItem {
  final String label;
  final String value;
  final bool isBold;
  final bool isDiscount;
  const OrderSummaryItem({
    required this.label,
    required this.value,
    this.isBold = false,
    this.isDiscount = false,
  });
}
