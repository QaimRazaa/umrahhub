import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:umrahhub/shared/widgets/slider/carousal_slider.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/images.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class PackageDetailsHeader extends StatelessWidget {
  final List<String> images;
  final String? badge;
  final VoidCallback? onBack;
  final VoidCallback? onShare;
  final VoidCallback? onWishlist;

  const PackageDetailsHeader({
    super.key,
    required this.images,
    this.badge,
    this.onBack,
    this.onShare,
    this.onWishlist,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AppCarousel(images: images),

        Positioned(
          top: AppSizes.height(6),
          left: AppSizes.width(4),
          right: AppSizes.width(4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: onBack ?? () => context.pop(),
                child: Image.asset(
                  AppImages.backButton,
                  height: AppSizes.height(5),
                ),
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: onShare,
                    child: Image.asset(
                      AppImages.shareButton,
                      height: AppSizes.height(5),
                    ),
                  ),
                  SizedBox(width: AppSizes.width(2)),
                  GestureDetector(
                    onTap: onWishlist,
                    child: Image.asset(
                      AppImages.likeButton,
                      height: AppSizes.height(5),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),

        if (badge != null)
          Positioned(
            bottom: AppSizes.height(3),
            left: AppSizes.width(4),
            child: Container(
              padding: AppSizes.paddingSymmetric(h: 2, v: .5),
              decoration: BoxDecoration(
                color: AppColors.darkBlue,
                borderRadius: BorderRadius.circular(AppSizes.radius(2)),
              ),
              child: AppText(
                badge!,
                style: AppTextStyles.bodySmall,
                color: AppColors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
      ],
    );
  }
}
