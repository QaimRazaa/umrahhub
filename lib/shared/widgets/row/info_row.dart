import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class InfoRow extends StatelessWidget {
  final List<InfoRowItem> items;
  final double? spacing;
  final MainAxisAlignment mainAxisAlignment;
  final bool shrink;

  const InfoRow({
    super.key,
    required this.items,
    this.spacing,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.shrink = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: shrink ? MainAxisSize.min : MainAxisSize.max,
      mainAxisAlignment: mainAxisAlignment,
      children:
          items
              .expand(
                (item) => [
                  shrink ? item : Flexible(child: item),
                  SizedBox(width: spacing ?? AppSizes.width(2)),
                ],
              )
              .toList()
            ..removeLast(),
    );
  }
}

class InfoRowItem extends StatelessWidget {
  final Widget icon;
  final String text;
  final Color? textColor;
  final TextStyle? textStyle;
  final int? maxLines;
  final TextOverflow? overflow;

  const InfoRowItem({
    super.key,
    required this.icon,
    required this.text,
    this.textColor,
    this.textStyle,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon,
        SizedBox(width: AppSizes.width(1)),
        Flexible(
          child: AppText(
            text,
            style: textStyle ?? AppTextStyles.body,
            color: textColor ?? AppColors.grey,
            maxLines: maxLines,
            overflow: overflow ?? TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
