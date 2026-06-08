import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/divider/dashed_divider.dart';
import 'package:umrahhub/shared/widgets/row/route_row.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class FlightCard extends StatelessWidget {
  final String airlineLogo;
  final String airlineName;
  final String duration;
  final String fromCity;
  final String fromCode;
  final String toCity;
  final String toCode;

  const FlightCard({
    super.key,
    required this.airlineLogo,
    required this.airlineName,
    required this.duration,
    required this.fromCity,
    required this.fromCode,
    required this.toCity,
    required this.toCode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: AppSizes.paddingAll(4),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(AppSizes.radius(4)),
        boxShadow: [
          BoxShadow(
            color: AppColors.black.withAlpha(15),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          RouteRow(
            vehicleLogo: airlineLogo,
            vehicleName: airlineName,
            badge: duration,
            fromCity: fromCity,
            fromCode: fromCode,
            toCity: toCity,
            toCode: toCode,
            centerIcon: Icons.flight,
          ),
          Padding(
            padding: AppSizes.paddingOnly(top: 2, bottom: 2),
            child: const DashedDivider(),
          ),
          RouteRow(
            vehicleLogo: airlineLogo,
            vehicleName: airlineName,
            badge: duration,
            fromCity: fromCity,
            fromCode: fromCode,
            toCity: toCity,
            toCode: toCode,
            centerIcon: Icons.flight,
          ),
        ],
      ),
    );
  }
}
