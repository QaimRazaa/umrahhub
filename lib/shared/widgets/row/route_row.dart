import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/divider/dashed_divider.dart';
import 'package:umrahhub/shared/widgets/row/info_row.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class RouteRow extends StatelessWidget {
  final String vehicleLogo;
  final String vehicleName;
  final String badge;
  final String fromCity;
  final String fromCode;
  final String toCity;
  final String toCode;
  final IconData centerIcon;

  const RouteRow({
    super.key,
    required this.vehicleLogo,
    required this.vehicleName,
    required this.badge,
    required this.fromCity,
    required this.fromCode,
    required this.toCity,
    required this.toCode,
    required this.centerIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InfoRow(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          items: [
            InfoRowItem(
              icon: ClipOval(
                child: Image.asset(
                  vehicleLogo,
                  width: AppSizes.width(6),
                  height: AppSizes.width(6),
                  fit: BoxFit.cover,
                ),
              ),
              text: vehicleName,
              textColor: AppColors.grey,
            ),
            InfoRowItem(
              icon: Container(
                padding: AppSizes.paddingSymmetric(h: 3, v: 1),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(AppSizes.radius(2)),
                ),
                child: AppText(
                  badge,
                  style: AppTextStyles.caption,
                  color: AppColors.textDark,
                ),
              ),
              text: '',
            ),
          ],
        ),
        SizedBox(height: AppSizes.height(2)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  fromCity,
                  style: AppTextStyles.bodyMedium,
                  color: AppColors.darkBlue,
                ),
                AppText(
                  fromCode,
                  style: AppTextStyles.bodySmall,
                  color: AppColors.grey,
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: AppSizes.paddingSymmetric(h: 6),
                child: Row(
                  children: [
                    Container(
                      width: AppSizes.width(2),
                      height: AppSizes.width(2),
                      decoration: const BoxDecoration(
                        color: AppColors.darkBlue,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const Expanded(child: DashedDivider()),
                    Icon(
                      centerIcon,
                      color: AppColors.darkBlue,
                      size: AppSizes.icon(3),
                    ),
                    const Expanded(child: DashedDivider()),
                    Container(
                      width: AppSizes.width(2),
                      height: AppSizes.width(2),
                      decoration: const BoxDecoration(
                        color: AppColors.darkBlue,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                AppText(
                  toCity,
                  style: AppTextStyles.bodyMedium,
                  color: AppColors.darkBlue,
                ),
                AppText(
                  toCode,
                  style: AppTextStyles.bodySmall,
                  color: AppColors.grey,
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: AppSizes.height(1)),
      ],
    );
  }
}
