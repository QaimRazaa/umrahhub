import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:umrahhub/core/routes/app_routes.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/bottom_bar.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/tabs/faqs/faqs_tab.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/tabs/inclusions/inclusions_tab.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/tabs/overview/overview_tab.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/package_tabs.dart';
import 'package:umrahhub/features/main/view/package_detail/widgets/tabs/reviews/reviews_tab.dart';
import 'package:umrahhub/features/main/viewmodel/package_detail/package_tab_viewmodel.dart';
import 'package:umrahhub/shared/widgets/chips/inclusion_chip.dart';
import 'package:umrahhub/shared/widgets/header/package_detail_header.dart';
import 'package:umrahhub/shared/widgets/list/horizontal_list.dart';
import 'package:umrahhub/shared/widgets/row/info_row.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/images.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class PackageDetailScreen extends ConsumerWidget {
  const PackageDetailScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      bottomNavigationBar: PackageDetailBottomBar(
        price: '\$2,400',
        onCustomize: () {
          context.push(AppRoutes.customizePackage);
        },
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            PackageDetailsHeader(
              images: [AppImages.kabbah, AppImages.image3, AppImages.image4],
              badge: 'PREMIUM',
              onShare: () {},
              onWishlist: () {},
            ),
            Padding(
              padding: AppSizes.paddingSymmetric(h: 3, v: .5),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: AppSizes.height(2)),
                  AppText(
                    'Royal Umrah Experience',
                    style: AppTextStyles.subheading,
                  ),
                  InfoRow(
                    items: [
                      InfoRowItem(
                        icon: Icon(
                          Icons.location_on_outlined,
                          color: AppColors.darkBlue,
                          size: AppSizes.icon(2),
                        ),
                        text: 'Makkah & Madinah, Saudi Arabia',
                      ),
                    ],
                  ),
                  SizedBox(height: AppSizes.height(1)),
                  InfoRow(
                    items: [
                      InfoRowItem(
                        icon: Icon(
                          Icons.star_rounded,
                          color: AppColors.gold,
                          size: AppSizes.icon(2),
                        ),
                        text: '4.9',
                        textColor: AppColors.textDark,
                        textStyle: AppTextStyles.body.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      InfoRowItem(
                        icon: const SizedBox.shrink(),
                        text: '(128 reviews)',
                        textColor: AppColors.grey,
                      ),
                      InfoRowItem(
                        icon: Icon(
                          Icons.watch_later_outlined,
                          color: AppColors.darkBlue,
                          size: AppSizes.icon(1.8),
                        ),
                        text: '14 Days',
                        textColor: AppColors.grey,
                      ),
                    ],
                  ),
                  SizedBox(height: AppSizes.height(2)),
                  HorizontalListView<String>(
                    height: AppSizes.height(5),
                    padding: EdgeInsets.zero,
                    items: const [
                      'Visa Included',
                      'Flights Included',
                      'Transfers Included',
                    ],
                    itemBuilder: (context, item, index) =>
                        InclusionChip(label: item),
                  ),
                ],
              ),
            ),
            SizedBox(height: AppSizes.height(2)),
            Container(
              color: AppColors.offWhite,
              child: Column(
                children: [
                  PackageTabs(
                    tabs: ['Overview', 'Inlcusions', 'Reviews', "FAQ's"],
                  ),
                  [
                    const OverviewTab(),
                    const InclusionsTab(),
                    const ReviewsTab(),
                    const FaqTab(),
                  ][ref.watch(packageTabProvider)],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
