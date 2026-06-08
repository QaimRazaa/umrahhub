import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:umrahhub/core/routes/app_routes.dart';
import 'package:umrahhub/features/main/view/customize_package/widgets/departure_card.dart';
import 'package:umrahhub/features/main/view/customize_package/widgets/night_card.dart';
import 'package:umrahhub/features/main/view/customize_package/widgets/pilgrims_card.dart';
import 'package:umrahhub/features/main/view/customize_package/widgets/room_pref_card.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/bottom_bar.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/tabs/overview/flight_card.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/tabs/overview/transfer_card.dart';
import 'package:umrahhub/shared/widgets/appbar/appbar.dart';
import 'package:umrahhub/shared/widgets/card/accomodation_card.dart';
import 'package:umrahhub/shared/widgets/section/content_section.dart';
import 'package:umrahhub/shared/widgets/section/section_heading.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/images.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class CustomizePackageScreen extends StatelessWidget {
  const CustomizePackageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: PackageDetailBottomBar(
        price: '\$2,400',
        buttonText: 'Proceed to Package Details',
        onCustomize: () {
          context.push(AppRoutes.personalInformation);
        },
      ),
      appBar: const AppAppBar(title: 'Customize Your Journey'),
      backgroundColor: AppColors.offWhite,
      body: SingleChildScrollView(
        padding: AppSizes.paddingAll(4),
        child: Column(
          children: [
            const DepartureCard(),
            SizedBox(height: AppSizes.height(2)),
            const PilgrimsCard(),
            SizedBox(height: AppSizes.height(2)),
            const NightsCard(),
            SizedBox(height: AppSizes.height(2)),
            const RoomTypeCard(),
            SizedBox(height: AppSizes.height(2)),
            SectionHeader(
              title: 'Accommodation',
              actionText: 'View All',
              onActionTap: () {
                context.push(AppRoutes.accommodationsList);
              },
            ),
            SizedBox(height: AppSizes.height(1.5)),
            AccommodationCard(
              imagePath: AppImages.kabbah,
              badge: '5-Star · Haram View',
              title: 'Fairmont Hotel Makkah (Near Haram)',
              location: 'Fairmont Makkah Clock Royal Tower, Makkah',
              distance: '5 minutes from Haram',
              roomType: 'Double Standard Room',
              price: '\$2,499',
              onTap: () {},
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
