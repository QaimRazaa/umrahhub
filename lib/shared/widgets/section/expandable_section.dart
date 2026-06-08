import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:umrahhub/shared/viewmodels/sections/expandable_section_viewmodel.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class ExpandableItem extends ConsumerWidget {
  final String title;
  final Widget child;

  const ExpandableItem({super.key, required this.title, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expanded = ref.watch(expandableItemProvider(title));

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () =>
                ref.read(expandableItemProvider(title).notifier).state =
                    !expanded,
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: AppSizes.paddingSymmetric(h: 4, v: 2),
              child: Row(
                children: [
                  Expanded(
                    child: AppText(
                      title,
                      style: AppTextStyles.lightText.copyWith(
                        color: AppColors.darkBlue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Icon(
                    expanded ? Icons.keyboard_arrow_down : Icons.chevron_right,
                    color: AppColors.darkBlue,
                    size: AppSizes.icon(2.5),
                  ),
                ],
              ),
            ),
          ),
          if (expanded)
            Padding(
              padding: AppSizes.paddingSymmetric(
                h: 4,
                v: 0,
              ).copyWith(bottom: AppSizes.height(2)),
              child: child,
            ),
        ],
      ),
    );
  }
}
