import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:umrahhub/core/routes/app_routes.dart';
import 'package:umrahhub/features/main/view/home/widgets/home_screen_header.dart';
import 'package:umrahhub/shared/widgets/card/package_card.dart';
import 'package:umrahhub/shared/widgets/list/horizontal_list.dart';
import 'package:umrahhub/shared/widgets/section/section_heading.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/images.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _packages = [
    {
      'image': AppImages.kabbah,
      'title': 'Royal Umrah Experience',
      'subtitle': '14 Days · 5-Star Hotels',
      'price': '\$2,499',
      'rating': 4.9,
    },
    {
      'image': AppImages.image4,
      'title': 'Royal Haram View Experience',
      'subtitle': '14 Days · 5-Star Hotels',
      'price': '\$2,499',
      'rating': 4.9,
    },
    {
      'image': AppImages.image3,
      'title': 'Royal Umrah Experience',
      'subtitle': '14 Days · 5-Star Hotels',
      'price': '\$2,499',
      'rating': 4.9,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SingleChildScrollView(
        child: Column(
          children: [
            HomeScreenHeader(),
            SizedBox(height: AppSizes.height(2)),

            Padding(
              padding: AppSizes.paddingSymmetric(h: 5, v: 1),
              child: SectionHeader(
                title: 'Popular Umrah Packages',
                actionText: 'See All',

                onActionTap: () {},
              ),
            ),
            SizedBox(height: AppSizes.height(2)),
            HorizontalListView<Map<String, dynamic>>(
              height: AppSizes.height(48),
              items: _packages,
              itemBuilder: (context, item, index) => PackageCard(
                imagePath: item['image'],
                title: item['title'],
                subtitle: item['subtitle'],
                price: item['price'],
                rating: item['rating'],
                onTap: () {
                  context.push(AppRoutes.packageDetail);
                },
              ),
            ),
            Padding(
              padding: AppSizes.paddingSymmetric(h: 5, v: 3),
              child: SectionHeader(
                title: 'Hajj Packages',
                actionText: 'See All',
                onActionTap: () {},
              ),
            ),
            HorizontalListView<Map<String, dynamic>>(
              height: AppSizes.height(48),
              items: _packages,
              itemBuilder: (context, item, index) => PackageCard(
                imagePath: item['image'],
                title: item['title'],
                subtitle: item['subtitle'],
                price: item['price'],
                rating: item['rating'],
                onTap: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
