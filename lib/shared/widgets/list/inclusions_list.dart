import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class InclusionList extends StatelessWidget {
  final String title;
  final List<String> items;

  const InclusionList({super.key, required this.title, required this.items});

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
        ...items.map(
          (item) => Padding(
            padding: EdgeInsets.only(bottom: AppSizes.height(1)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: AppSizes.height(1),
                    right: AppSizes.width(2),
                  ),
                  child: Icon(
                    Icons.circle,
                    size: AppSizes.icon(0.7),
                    color: AppColors.textDark,
                  ),
                ),
                Expanded(
                  child: AppText(
                    item,
                    style: AppTextStyles.body,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
