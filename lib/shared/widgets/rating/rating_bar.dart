import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class AppRatingBar extends StatelessWidget {
  final double rating;
  final double? itemSize;
  final bool ignoreGestures;
  final Function(double)? onRatingUpdate;

  const AppRatingBar({
    super.key,
    required this.rating,
    this.itemSize,
    this.ignoreGestures = true,
    this.onRatingUpdate,
  });

  @override
  Widget build(BuildContext context) {
    return RatingBar.builder(
      initialRating: rating,
      ignoreGestures: ignoreGestures,
      itemSize: itemSize ?? AppSizes.icon(2),
      itemBuilder: (_, __) => Icon(Icons.star_rounded, color: AppColors.gold),
      unratedColor: AppColors.grey.withValues(alpha: 0.3),
      onRatingUpdate: onRatingUpdate ?? (_) {},
    );
  }
}
