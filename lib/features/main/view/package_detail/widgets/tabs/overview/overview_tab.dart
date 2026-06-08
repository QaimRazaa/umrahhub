import 'package:flutter/material.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/tabs/overview/flight_card.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/tabs/overview/transfer_card.dart';
import 'package:umrahhub/shared/widgets/section/content_section.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/images.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class OverviewTab extends StatelessWidget {
  const OverviewTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSizes.paddingSymmetric(h: 4, v: 2),
      child: ContentSection(
        title: 'About This Package',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              'Experience the ultimate spiritual journey with our Royal Umrah Experience. This meticulously curated 14-day package offers an unparalleled pilgrimage experience combining luxury accommodations, expert guidance, and deeply meaningful spiritual encounters.',
              style: AppTextStyles.body,
              color: AppColors.textDark,
            ),
            SizedBox(height: AppSizes.height(2)),
            AppText(
              'Stay at the finest 5-star hotels within walking distance of Masjid al-Haram in Makkah and Al-Masjid an-Nabawi in Madinah. Our dedicated scholars and guides will enrich your journey with profound knowledge and spiritual insight.',
              style: AppTextStyles.body,
              color: AppColors.textDark,
            ),
            SizedBox(height: AppSizes.height(2)),
            ContentSection(
              title: 'Flights Information',
              child: FlightCard(
                airlineLogo: AppImages.qatar,
                airlineName: 'Qatar Airways',
                duration: '7 hrs 15 mins',
                fromCity: 'Lahore',
                fromCode: 'LHR',
                toCity: 'Jeddah',
                toCode: 'JED',
              ),
            ),
            SizedBox(height: AppSizes.height(2)),
            ContentSection(
              title: 'Transfers Information',
              child: TransferCard(
                routes: const [
                  TransferRoute(
                    vehicleName: 'Toyota',
                    badge: '3 Passengers',
                    fromCity: 'Jeddah',
                    fromCode: 'AIRPORT',
                    toCity: 'Makkah',
                    toCode: 'CITY',
                  ),
                  TransferRoute(
                    vehicleName: 'Toyota',
                    badge: '3 Passengers',
                    fromCity: 'Lahore',
                    fromCode: 'LHR',
                    toCity: 'Jeddah',
                    toCode: 'JED',
                  ),
                  TransferRoute(
                    vehicleName: 'Toyota',
                    badge: '3 Passengers',
                    fromCity: 'Lahore',
                    fromCode: 'LHR',
                    toCity: 'Jeddah',
                    toCode: 'JED',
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
