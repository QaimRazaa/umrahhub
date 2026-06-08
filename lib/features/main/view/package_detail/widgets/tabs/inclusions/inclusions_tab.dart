import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/list/inclusions_list.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class InclusionsTab extends StatelessWidget {
  const InclusionsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSizes.paddingSymmetric(h: 4, v: 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          InclusionList(
            title: 'Inclusions',
            items: const [
              'Accommodation in Makkah & Madinah',
              'Airport Transfers intercity',
              'Flights (Optional)',
              'Activities (Optional)',
            ],
          ),
          SizedBox(height: AppSizes.height(3)),
          InclusionList(
            title: 'Exclusions',
            items: const [
              'Add-ons not included',
              'Early check-in & check-out charges',
              'Anything not mentioned in inclusions',
              'Hotel Parking',
              'Personal Expenses',
            ],
          ),
        ],
      ),
    );
  }
}
