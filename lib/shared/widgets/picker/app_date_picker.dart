import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class AppDatePicker extends StatelessWidget {
  final String? selectedDate;
  final ValueChanged<String> onDateSelected;
  final String hint;
  final double? height;

  const AppDatePicker({
    super.key,
    required this.onDateSelected,
    this.selectedDate,
    this.hint = 'Select Date',
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => DatePicker.showDatePicker(
        context,
        minTime: DateTime.now(),
        maxTime: DateTime.now().add(const Duration(days: 365)),
        currentTime: DateTime.now(),
        onConfirm: (date) =>
            onDateSelected('${date.day}/${date.month}/${date.year}'),
      ),
      child: AppContainer(
        height: height ?? AppSizes.height(6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            AppText(
              selectedDate ?? hint,
              style: AppTextStyles.body,
              color: AppColors.grey,
            ),
            Icon(
              Icons.calendar_today_outlined,
              color: AppColors.grey,
              size: AppSizes.icon(2.2),
            ),
          ],
        ),
      ),
    );
  }
}
