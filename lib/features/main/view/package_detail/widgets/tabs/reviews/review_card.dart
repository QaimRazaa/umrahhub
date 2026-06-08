import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/rating/rating_bar.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/images.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class ReviewCard extends StatelessWidget {
  final String name;
  final String date;
  final double rating;
  final String review;

  const ReviewCard({
    super.key,
    required this.name,
    required this.date,
    required this.rating,
    required this.review,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSizes.height(2)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: AppSizes.width(5),
                backgroundImage: AssetImage(AppImages.user),
              ),
              SizedBox(width: AppSizes.width(3)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      name,
                      style: AppTextStyles.body.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                      color: AppColors.darkBlue,
                    ),
                    SizedBox(height: AppSizes.height(0.5)),
                    AppRatingBar(rating: rating),
                  ],
                ),
              ),
              Icon(
                Icons.more_vert,
                color: AppColors.grey,
                size: AppSizes.icon(2.5),
              ),
            ],
          ),
          SizedBox(height: AppSizes.height(1.5)),
          AppText(review, style: AppTextStyles.body, color: AppColors.textDark),
          SizedBox(height: AppSizes.height(1.5)),
        ],
      ),
    );
  }
}
