import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class PackageCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;
  final String price;
  final double rating;
  final VoidCallback? onTap;

  const PackageCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.rating,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: AppSizes.width(64),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radius(4)),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha(6),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with rating badge
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppSizes.radius(4)),
                    topRight: Radius.circular(AppSizes.radius(4)),
                  ),
                  child: Image.asset(
                    imagePath,
                    height: AppSizes.height(30),
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                // Rating badge
                Positioned(
                  top: AppSizes.height(1.5),
                  right: AppSizes.width(3),
                  child: Container(
                    padding: AppSizes.paddingSymmetric(h: 3, v: 0.8),
                    decoration: BoxDecoration(
                      color: AppColors.black.withAlpha(120),
                      borderRadius: BorderRadius.circular(AppSizes.radius(5)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.star_rounded,
                          color: AppColors.gold,
                          size: AppSizes.icon(1.8),
                        ),
                        SizedBox(width: AppSizes.width(1)),
                        AppText(
                          rating.toString(),
                          style: AppTextStyles.body,
                          color: AppColors.white,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Info section
            Padding(
              padding: AppSizes.paddingSymmetric(h: 4, v: 2.5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    title,
                    style: AppTextStyles.bodyMedium,
                    color: AppColors.textDark,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: AppSizes.height(0.5)),
                  AppText(
                    subtitle,
                    style: AppTextStyles.caption,
                    color: AppColors.grey,
                  ),
                  SizedBox(height: AppSizes.height(1)),
                  AppText(
                    'From',
                    style: AppTextStyles.caption,
                    color: AppColors.grey,
                  ),
                  AppText(
                    price,
                    style: AppTextStyles.subheading,
                    color: AppColors.gold,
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
