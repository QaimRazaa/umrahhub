import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/row/info_row.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class AccommodationCard extends StatelessWidget {
  final String imagePath;
  final String badge;
  final String title;
  final String location;
  final String distance;
  final String roomType;
  final String price;
  final VoidCallback? onTap;

  const AccommodationCard({
    super.key,
    required this.imagePath,
    required this.badge,
    required this.title,
    required this.location,
    required this.distance,
    required this.roomType,
    required this.price,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radius(4)),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha(20),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image + badge
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(AppSizes.radius(4)),
                    topRight: Radius.circular(AppSizes.radius(4)),
                  ),
                  child: Image.asset(
                    imagePath,
                    height: AppSizes.height(28),
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: AppSizes.height(1.5),
                  left: AppSizes.width(3),
                  child: Container(
                    padding: AppSizes.paddingSymmetric(h: 3, v: 0.8),
                    decoration: BoxDecoration(
                      color: AppColors.black.withAlpha(160),
                      borderRadius: BorderRadius.circular(AppSizes.radius(5)),
                    ),
                    child: InfoRow(
                      shrink: true,
                      items: [
                        InfoRowItem(
                          icon: Icon(
                            Icons.star_rounded,
                            color: AppColors.gold,
                            size: AppSizes.icon(1.8),
                          ),
                          text: badge,
                          textColor: AppColors.white,
                          textStyle: AppTextStyles.caption.copyWith(
                            color: AppColors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Info
            Padding(
              padding: AppSizes.paddingSymmetric(h: 4, v: 2.5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          title,
                          style: AppTextStyles.subheading,
                          color: AppColors.textDark,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: AppSizes.height(0.8)),
                        InfoRow(
                          items: [
                            InfoRowItem(
                              icon: Icon(
                                Icons.location_on_outlined,
                                color: AppColors.grey,
                                size: AppSizes.icon(1.8),
                              ),
                              text: location,
                              textColor: AppColors.grey,
                              textStyle: AppTextStyles.caption,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                        SizedBox(height: AppSizes.height(0.5)),
                        InfoRow(
                          items: [
                            InfoRowItem(
                              icon: Icon(
                                Icons.route_outlined,
                                color: AppColors.grey,
                                size: AppSizes.icon(1.8),
                              ),
                              text: distance,
                              textColor: AppColors.grey,
                              textStyle: AppTextStyles.caption,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                        SizedBox(height: AppSizes.height(0.5)),
                        InfoRow(
                          items: [
                            InfoRowItem(
                              icon: Icon(
                                Icons.door_back_door_outlined,
                                color: AppColors.grey,
                                size: AppSizes.icon(1.8),
                              ),
                              text: roomType,
                              textColor: AppColors.grey,
                              textStyle: AppTextStyles.caption,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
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
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
