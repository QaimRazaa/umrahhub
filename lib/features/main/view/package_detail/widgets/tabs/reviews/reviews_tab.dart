import 'package:flutter/material.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/tabs/reviews/rating_summary_card.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/tabs/reviews/review_card.dart';
import 'package:umrahhub/shared/widgets/section/content_section.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class ReviewsTab extends StatelessWidget {
  const ReviewsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSizes.paddingSymmetric(h: 4, v: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RatingSummaryCard(
            rating: 4.0,
            totalReviews: 52,
            breakdown: {5: 0.8, 4: 0.6, 3: 0.3, 2: 0.1, 1: 0.02},
          ),
          SizedBox(height: AppSizes.height(2)),
          ContentSection(
            title: 'Customer Reviews',
            child: Column(
              children: const [
                ReviewCard(
                  name: 'Ahmed Raza',
                  date: '2 mins ago',
                  rating: 5.0,
                  review:
                      'Excellent experience overall. The hotel was very close to Haram and transportation was always on time. Highly recommended for families.',
                ),
                ReviewCard(
                  name: 'Fatima Ali',
                  date: '1 day ago',
                  rating: 4.0,
                  review:
                      'Very well organized trip. Everything was handled professionally. Would highly recommend to anyone planning Umrah.',
                ),
                ReviewCard(
                  name: 'Mohammad Yusuf',
                  date: '3 days ago',
                  rating: 4.0,
                  review:
                      'Great package overall. The hotel was close to Haram which made it very convenient for prayers.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
