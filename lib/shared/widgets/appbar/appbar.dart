import 'package:flutter/material.dart';
import 'package:umrahhub/utils/constants/images.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class AppAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBack;

  const AppAppBar({super.key, required this.title, this.onBack});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: GestureDetector(
        onTap: onBack ?? () => Navigator.pop(context),
        child: Padding(
          padding: AppSizes.paddingOnly(left: 4),
          child: Image.asset(AppImages.backButton2, height: AppSizes.height(5)),
        ),
      ),
      title: Text(title, style: AppTextStyles.subheading),
      centerTitle: true,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
