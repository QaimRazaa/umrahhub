import 'package:flutter/material.dart';
import 'package:umrahhub/utils/constants/colors.dart';

class DashedDivider extends StatelessWidget {
  const DashedDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(
        30,
        (i) => Expanded(
          child: Container(
            height: 1,
            color: i.isEven
                ? AppColors.darkBlue.withAlpha(80)
                : Colors.transparent,
          ),
        ),
      ),
    );
  }
}
