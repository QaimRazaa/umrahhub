import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:umrahhub/features/main/viewmodel/customize_package/customize_package_viewmodel.dart';
import 'package:umrahhub/shared/widgets/chips/selectable_chip.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/shared/widgets/dropdown/app_dropdown.dart';
import 'package:umrahhub/shared/widgets/picker/app_date_picker.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

const _cities = [
  'Islamabad (ISB)',
  'Lahore (LHE)',
  'Karachi (KHI)',
  'Peshawar (PEW)',
  'Multan (MUX)',
  'Quetta (UET)',
];

const _cabinClasses = ['Economy', 'Business', 'First Class', 'Premium Economy'];

class DepartureCard extends ConsumerWidget {
  const DepartureCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedCity = ref.watch(departureCityProvider);
    final selectedDate = ref.watch(departureDateProvider);
    final selectedCabin = ref.watch(cabinClassProvider);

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
            'Select Departure',
            style: AppTextStyles.body,
            color: AppColors.darkBlue,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: AppSizes.height(2)),

          // City Dropdown
          AppDropdown<String>(
            hint: 'Islamabad (ISB)',
            value: selectedCity,
            items: _cities
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (val) =>
                ref.read(departureCityProvider.notifier).state = val,
          ),

          SizedBox(height: AppSizes.height(1.5)),

          // Replace GestureDetector + AppContainer with just:
          AppDatePicker(
            selectedDate: selectedDate,
            onDateSelected: (date) =>
                ref.read(departureDateProvider.notifier).state = date,
          ),

          SizedBox(height: AppSizes.height(2)),

          AppText(
            'Cabin Class',
            style: AppTextStyles.body,
            color: AppColors.darkBlue,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: AppSizes.height(1.5)),

          // Cabin Class chips
          Wrap(
            spacing: AppSizes.width(2),
            runSpacing: AppSizes.height(1),
            children: _cabinClasses
                .map(
                  (cabin) => SelectableChip(
                    label: cabin,
                    isSelected: selectedCabin == cabin,
                    onTap: () =>
                        ref.read(cabinClassProvider.notifier).state = cabin,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
