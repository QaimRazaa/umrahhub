import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:umrahhub/features/main/viewmodel/customize_package/customize_package_viewmodel.dart';
import 'package:umrahhub/shared/widgets/button/elevated_button.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/shared/widgets/divider/app_divider.dart';
import 'package:umrahhub/shared/widgets/row/counter_row.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class PilgrimsCard extends ConsumerWidget {
  final int roomNumber;
  final VoidCallback? onAddRoom;

  const PilgrimsCard({super.key, this.roomNumber = 1, this.onAddRoom});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final adults = ref.watch(adultsProvider);
    final children = ref.watch(childrenProvider);
    final infants = ref.watch(infantsProvider);

    return AppContainer(
      color: AppColors.white,
      borderRadius: AppSizes.radius(4),
      padding: AppSizes.paddingAll(4),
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
          AppText(
            'Number of Pilgrims  (Room $roomNumber)',
            style: AppTextStyles.body,
            color: AppColors.darkBlue,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: AppSizes.height(2)),
          CounterRow(
            label: 'Adults',
            sublabel: 'Age 12 and above',
            count: adults,
            onDecrement: () => ref.read(adultsProvider.notifier).state =
                (adults - 1).clamp(1, 99),
            onIncrement: () =>
                ref.read(adultsProvider.notifier).state = adults + 1,
          ),
          const AppDivider(),
          CounterRow(
            label: 'Children',
            sublabel: 'Age 2–11 · 50% discount',
            count: children,
            onDecrement: () => ref.read(childrenProvider.notifier).state =
                (children - 1).clamp(0, 99),
            onIncrement: () =>
                ref.read(childrenProvider.notifier).state = children + 1,
          ),
          const AppDivider(),
          CounterRow(
            label: 'Infants',
            sublabel: 'Under 2 · Free of charge',
            count: infants,
            onDecrement: () => ref.read(infantsProvider.notifier).state =
                (infants - 1).clamp(0, 99),
            onIncrement: () =>
                ref.read(infantsProvider.notifier).state = infants + 1,
          ),
          SizedBox(height: AppSizes.height(2)),
          Align(
            alignment: Alignment.centerRight,
            child: CustomElevatedButton(
              text: 'Add New Room',
              onPressed: onAddRoom,
              backgroundColor: AppColors.darkBlue,
              borderRadius: AppSizes.radius(.8),
              textColor: AppColors.white,
              width: AppSizes.width(8),
              height: AppSizes.height(.7),
              textStyle: AppTextStyles.lightText.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.white,
                fontSize: AppSizes.font(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
