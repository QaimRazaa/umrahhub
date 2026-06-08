import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:umrahhub/features/main/viewmodel/customize_package/customize_package_viewmodel.dart';
import 'package:umrahhub/shared/widgets/card/selectable_option_card.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

const _roomTypes = [
  {
    'title': 'Single Room',
    'subtitle': 'Private room · Haram view',
    'badge': '-\$100',
  },
  {
    'title': 'Double Room',
    'subtitle': '2 persons sharing · Haram view',
    'badge': 'Included',
  },
  {
    'title': 'Family Suite',
    'subtitle': 'Up to 4 persons · Premium view',
    'badge': '+\$1,200',
  },
];

class RoomTypeCard extends ConsumerWidget {
  const RoomTypeCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedRoom = ref.watch(roomTypeProvider);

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
            'Room Type Preference',
            style: AppTextStyles.body,
            color: AppColors.darkBlue,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: AppSizes.height(2)),
          ..._roomTypes.map(
            (room) => Padding(
              padding: AppSizes.paddingOnly(bottom: 1.5),
              child: SelectableOptionCard(
                title: room['title']!,
                subtitle: room['subtitle']!,
                badge: room['badge']!,
                isSelected: selectedRoom == room['title'],
                onTap: () =>
                    ref.read(roomTypeProvider.notifier).state = room['title'],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
