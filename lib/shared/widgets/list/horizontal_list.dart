import 'package:flutter/material.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class HorizontalListView<T> extends StatelessWidget {
  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final double? height;
  final double? itemSpacing;
  final EdgeInsetsGeometry? padding;

  const HorizontalListView({
    super.key,
    required this.items,
    required this.itemBuilder,
    this.height,
    this.itemSpacing,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: padding ?? AppSizes.paddingSymmetric(h: 4),
        itemCount: items.length,
        separatorBuilder: (_, __) =>
            SizedBox(width: itemSpacing ?? AppSizes.width(3)),
        itemBuilder: (context, index) =>
            itemBuilder(context, items[index], index),
      ),
    );
  }
}
