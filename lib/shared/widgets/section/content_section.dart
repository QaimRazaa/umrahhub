import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class ContentSection extends StatelessWidget {
  final String title;
  final Widget child;

  const ContentSection({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppText(
          title,
          style: AppTextStyles.subheading,
          color: AppColors.darkBlue,
        ),
        SizedBox(height: AppSizes.height(1.5)),
        child,
      ],
    );
  }
}
