import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/shared/widgets/row/info_row.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class PackageReviewCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String persons;
  final String dateRange;
  final String hotels;
  final String departure;
  final VoidCallback? onTap;

  const PackageReviewCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.persons,
    required this.dateRange,
    required this.hotels,
    required this.departure,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AppContainer(
        color: AppColors.white,
        padding: AppSizes.paddingSymmetric(h: 3, v: 2),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppSizes.radius(3)),
                  child: Image.asset(
                    imagePath,
                    width: AppSizes.width(30),
                    height: AppSizes.width(30),
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: AppSizes.width(4)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        title,
                        style: AppTextStyles.subheading,
                        color: AppColors.darkBlue,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: AppSizes.height(1.5)),
                      InfoRow(
                        shrink: true,
                        items: [
                          InfoRowItem(
                            icon: Icon(
                              Icons.person_outline,
                              color: AppColors.grey,
                              size: AppSizes.icon(2),
                            ),
                            text: persons,
                            textStyle: AppTextStyles.bodySmall,
                            textColor: AppColors.grey,
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.height(1)),
                      InfoRow(
                        shrink: true,
                        items: [
                          InfoRowItem(
                            icon: Icon(
                              Icons.calendar_month_outlined,
                              color: AppColors.grey,
                              size: AppSizes.icon(2),
                            ),
                            text: dateRange,
                            textStyle: AppTextStyles.bodySmall,
                            textColor: AppColors.grey,
                          ),
                        ],
                      ),
                      SizedBox(height: AppSizes.height(1)),
                      InfoRow(
                        shrink: true,
                        items: [
                          InfoRowItem(
                            icon: Icon(
                              Icons.bed_outlined,
                              color: AppColors.grey,
                              size: AppSizes.icon(2),
                            ),
                            text: hotels,
                            textStyle: AppTextStyles.bodySmall,
                            textColor: AppColors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: AppSizes.height(2)),
            Divider(color: AppColors.grey.withAlpha(40), height: 1),
            SizedBox(height: AppSizes.height(1.5)),
            AppContainer(
              child: InfoRow(
                items: [
                  InfoRowItem(
                    icon: Icon(
                      Icons.flight_takeoff_outlined,
                      color: AppColors.grey,
                      size: AppSizes.icon(2),
                    ),
                    text: departure,
                    textStyle: AppTextStyles.bodySmall,
                    textColor: AppColors.grey,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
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
