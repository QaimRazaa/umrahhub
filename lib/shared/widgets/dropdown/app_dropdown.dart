import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class AppDropdown<T> extends StatelessWidget {
  final T? value;
  final String hint;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;
  final double? height;

  const AppDropdown({
    super.key,
    required this.hint,
    required this.items,
    required this.onChanged,
    this.value,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return AppContainer(
      height: height ?? AppSizes.height(6),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          hint: AppText(hint, style: AppTextStyles.body, color: AppColors.grey),
          isExpanded: true,
          icon: Icon(
            Icons.keyboard_arrow_down,
            color: AppColors.grey,
            size: AppSizes.icon(2.5),
          ),
          style: AppTextStyles.body.copyWith(color: AppColors.textDark),
          onChanged: onChanged,
          items: items,
        ),
      ),
    );
  }
}
