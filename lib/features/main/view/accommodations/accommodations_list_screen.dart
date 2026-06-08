import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:umrahhub/core/routes/app_routes.dart';
import 'package:umrahhub/features/main/view/accommodations/widgets/accommodations_tab.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/bottom_bar.dart';
import 'package:umrahhub/features/main/viewmodel/accommodations/accommodations_screen_viewmodel.dart';
import 'package:umrahhub/shared/widgets/appbar/appbar.dart';
import 'package:umrahhub/shared/widgets/card/accomodation_card.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/images.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class AccomodationsListScreen extends ConsumerWidget {
  const AccomodationsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      bottomNavigationBar: PackageDetailBottomBar(
        price: '\$2,400',
        buttonText: 'Proceed to Payment',
        onCustomize: () {
          context.push(AppRoutes.personalInformation);
        },
      ),
      appBar: const AppAppBar(title: 'Select Accommodations'),
      backgroundColor: AppColors.offWhite,
      body: Column(
        children: [
          AccommodationTabs(tabs: const ['Makkah', 'Madinah']),
          Expanded(
            child: SingleChildScrollView(
              padding: AppSizes.paddingAll(4),
              child: [
                // Makkah tab
                Column(
                  children: [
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
                    AccommodationCard(
                      imagePath: AppImages.image3,
                      badge: '4-Star · City View',
                      title: 'Hilton Suites Makkah',
                      location: 'Ibrahim Al Khalil Road, Makkah',
                      distance: '10 minutes from Haram',
                      roomType: 'Twin Deluxe Room',
                      price: '\$1,799',
                      onTap: () {},
                    ),
                    SizedBox(height: AppSizes.height(2)),
                    AccommodationCard(
                      imagePath: AppImages.image4,
                      badge: '3-Star · Standard',
                      title: 'Al Safwah Royale Orchid Hotel',
                      location: 'Ajyad Street, Makkah',
                      distance: '15 minutes from Haram',
                      roomType: 'Single Standard Room',
                      price: '\$999',
                      onTap: () {},
                    ),
                  ],
                ),

                // Madinah tab
                Column(
                  children: [
                    AccommodationCard(
                      imagePath: AppImages.image2,
                      badge: '5-Star · Nabawi View',
                      title: 'Anwar Al Madinah Mövenpick',
                      location: 'King Fahd Road, Madinah',
                      distance: '2 minutes from Masjid Nabawi',
                      roomType: 'Double Standard Room',
                      price: '\$1,899',
                      onTap: () {},
                    ),
                    SizedBox(height: AppSizes.height(2)),
                    AccommodationCard(
                      imagePath: AppImages.image5,
                      badge: '4-Star · Garden View',
                      title: 'Pullman Zamzam Madinah',
                      location: 'King Abdul Aziz Road, Madinah',
                      distance: '5 minutes from Masjid Nabawi',
                      roomType: 'Twin Superior Room',
                      price: '\$1,399',
                      onTap: () {},
                    ),
                    SizedBox(height: AppSizes.height(2)),
                    AccommodationCard(
                      imagePath: AppImages.image3,
                      badge: '3-Star · Standard',
                      title: 'Al Eiman Royal Hotel',
                      location: 'Central Area, Madinah',
                      distance: '12 minutes from Masjid Nabawi',
                      roomType: 'Single Standard Room',
                      price: '\$799',
                      onTap: () {},
                    ),
                  ],
                ),
              ][ref.watch(accommodationTabProvider)],
            ),
          ),
        ],
      ),
    );
  }
}
