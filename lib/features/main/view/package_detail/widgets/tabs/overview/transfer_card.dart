import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/divider/dashed_divider.dart';
import 'package:umrahhub/shared/widgets/row/route_row.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/images.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class TransferCard extends StatelessWidget {
  final List<TransferRoute> routes;

  const TransferCard({super.key, required this.routes});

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
        children: routes
            .expand(
              (route) => [
                RouteRow(
                  vehicleLogo: AppImages.car,
                  vehicleName: route.vehicleName,
                  badge: route.badge,
                  fromCity: route.fromCity,
                  fromCode: route.fromCode,
                  toCity: route.toCity,
                  toCode: route.toCode,
                  centerIcon: Icons.directions_car,
                ),
                if (route != routes.last)
                  Padding(
                    padding: AppSizes.paddingOnly(top: 2, bottom: 2),
                    child: const DashedDivider(),
                  ),
              ],
            )
            .toList(),
      ),
    );
  }
}

class TransferRoute {
  final String vehicleName;
  final String badge;
  final String fromCity;
  final String fromCode;
  final String toCity;
  final String toCode;

  const TransferRoute({
    required this.vehicleName,
    required this.badge,
    required this.fromCity,
    required this.fromCode,
    required this.toCity,
    required this.toCode,
  });
}
