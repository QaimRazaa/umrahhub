import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:umrahhub/shared/viewmodels/navbar/navbar_viewmodel.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class NavigationMenu extends ConsumerWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(navigationProvider);
    final navigationNotifier = ref.read(navigationProvider.notifier);

    return Scaffold(
      body: navigationNotifier.getScreen(selectedIndex),
      bottomNavigationBar: Container(
        margin: AppSizes.paddingSymmetric(h: 4, v: 2),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(AppSizes.radius(10)),
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        padding: AppSizes.paddingSymmetric(h: 4, v: 1),
        child: GNav(
          backgroundColor: Colors.transparent,
          color: AppColors.grey,
          activeColor: Colors.white,
          tabBackgroundColor: AppColors.darkBlue,
          gap: AppSizes.width(1),
          padding: EdgeInsets.symmetric(
            horizontal: AppSizes.width(3),
            vertical: AppSizes.height(1.5),
          ),
          selectedIndex: selectedIndex,
          onTabChange: (index) => navigationNotifier.updateIndex(index),
          iconSize: AppSizes.icon(2.8),
          tabBorderRadius: AppSizes.radius(10),
          textStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w400,
            fontSize: AppSizes.font(12),
          ),
          tabs: const [
            GButton(icon: Icons.inventory_2_outlined, text: 'Packages'),
            GButton(icon: Icons.calendar_today_outlined, text: 'Bookings'),
            GButton(icon: Icons.home_outlined, text: 'Home'),
            GButton(icon: Icons.menu_book_outlined, text: 'Guide'),
            GButton(icon: Icons.person_outline, text: 'Profile'),
          ],
        ),
      ),
    );
  }
}
