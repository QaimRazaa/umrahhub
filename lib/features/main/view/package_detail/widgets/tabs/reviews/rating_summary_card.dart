import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/rating/rating_bar.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class RatingSummaryCard extends StatelessWidget {
  final double rating;
  final int totalReviews;
  final Map<int, double> breakdown; // {5: 0.8, 4: 0.6, 3: 0.3, 2: 0.1, 1: 0.02}

  const RatingSummaryCard({
    super.key,
    required this.rating,
    required this.totalReviews,
    required this.breakdown,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppSizes.paddingSymmetric(h: 4, v: 2),
      decoration: BoxDecoration(
        color: AppColors.offWhite,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              children: [5, 4, 3, 2, 1].map((star) {
                return Padding(
                  padding: EdgeInsets.only(bottom: AppSizes.height(0.8)),
                  child: Row(
                    children: [
                      AppText(
                        '$star',
                        style: AppTextStyles.body,
                        color: AppColors.textDark,
                      ),
                      SizedBox(width: AppSizes.width(1)),
                      Icon(
                        Icons.star_rounded,
                        color: AppColors.gold,
                        size: AppSizes.icon(2),
                      ),
                      SizedBox(width: AppSizes.width(2)),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: breakdown[star] ?? 0,
                            minHeight: 8,
                            backgroundColor: Colors.transparent,
                            valueColor: AlwaysStoppedAnimation(
                              AppColors.darkBlue,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(width: AppSizes.width(6)),
          Column(
            children: [
              AppText(
                rating.toStringAsFixed(1),
                style: AppTextStyles.heading.copyWith(
                  fontSize: AppSizes.font(36),
                ),
                color: AppColors.darkBlue,
              ),
              SizedBox(height: AppSizes.height(0.5)),
              AppRatingBar(rating: rating, itemSize: AppSizes.icon(2.5)),
              SizedBox(height: AppSizes.height(0.5)),
              AppText(
                '$totalReviews Reviews',
                style: AppTextStyles.body,
                color: AppColors.textDark,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
