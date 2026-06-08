import 'package:flutter/material.dart';
import 'package:umrahhub/shared/widgets/section/expandable_section.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class FaqTab extends StatelessWidget {
  const FaqTab({super.key});

  static const _faqs = [
    (
      'Can I customize my Umrah package?',
      'Yes, you can customize your package based on your budget, preferred hotels, travel dates, and duration of stay.',
    ),
    (
      'How do I book an Umrah package?',
      'You can book directly through the app by selecting your preferred package and completing the payment.',
    ),
    (
      'Are flights included in all packages?',
      'Flights are optional and can be added during the booking process.',
    ),
    (
      'Is payment secure on the app?',
      'Yes, all payments are encrypted and processed through secure payment gateways.',
    ),
    (
      'Can I book for my family or group?',
      'Yes, group bookings are supported. Contact support for large group discounts.',
    ),
    (
      'Can I reschedule my Umrah trip?',
      'Rescheduling is subject to availability and the package terms and conditions.',
    ),
    (
      'Do you offer customer support?',
      'Yes, 24/7 customer support is available via chat and phone.',
    ),
    (
      'What is the cancellation policy?',
      'Cancellation policies vary by package. Please review before booking.',
    ),
    (
      'Can I choose my hotel near Haram?',
      'Yes, hotel selection including proximity to Haram is available during booking.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: AppSizes.paddingSymmetric(h: 4, v: 2),
      child: Column(
        children: _faqs
            .map(
              (faq) => Padding(
                padding: EdgeInsets.only(bottom: AppSizes.height(1.5)),
                child: ExpandableItem(
                  title: faq.$1,
                  child: AppText(
                    faq.$2,
                    style: AppTextStyles.bodySmall,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
