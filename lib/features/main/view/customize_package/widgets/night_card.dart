import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:umrahhub/features/main/viewmodel/customize_package/customize_package_viewmodel.dart';
import 'package:umrahhub/shared/widgets/chips/selectable_chip.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

const _nights = [2, 3, 4, 5, 6, 7, 8, 9, 10];

class NightsCard extends ConsumerWidget {
  const NightsCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedNights = ref.watch(nightsProvider);

    return AppContainer(
      color: AppColors.white,
      borderRadius: AppSizes.radius(4),
      padding: AppSizes.paddingOnly(top: 4, bottom: 4, left: 0, right: 0),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withAlpha(15),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: AppSizes.paddingSymmetric(h: 4),
            child: AppText(
              'No of Nights',
              style: AppTextStyles.body,
              color: AppColors.darkBlue,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: AppSizes.height(1.5)),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: AppSizes.paddingSymmetric(h: 4),
            child: Row(
              children: _nights
                  .map(
                    (night) => Padding(
                      padding: EdgeInsets.only(right: AppSizes.width(2)),
                      child: SelectableChip(
                        label: '$night Nights',
                        isSelected: selectedNights == night,
                        onTap: () =>
                            ref.read(nightsProvider.notifier).state = night,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
