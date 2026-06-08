import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:umrahhub/shared/widgets/container/app_container.dart';
import 'package:umrahhub/shared/widgets/dropdown/app_dropdown.dart';
import 'package:umrahhub/shared/widgets/picker/app_date_picker.dart';
import 'package:umrahhub/shared/widgets/text/apptext.dart';
import 'package:umrahhub/shared/widgets/textfield/textfield.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class PersonalInfoForm extends ConsumerWidget {
  const PersonalInfoForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppContainer(
      color: AppColors.white,
      borderRadius: AppSizes.radius(4),
      padding: AppSizes.paddingAll(4),
      boxShadow: [
        BoxShadow(
          color: AppColors.black.withAlpha(15),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppText(
            'Lead Pilgrim Details',
            style: AppTextStyles.body,
            color: AppColors.darkBlue,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: AppSizes.height(2)),

          // Title + First Name
          Row(
            children: [
              SizedBox(
                width: AppSizes.width(28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      'Title',
                      style: AppTextStyles.bodySmall,
                      color: AppColors.textDark,
                    ),
                    SizedBox(height: AppSizes.height(0.8)),
                    AppDropdown<String>(
                      hint: 'Mr.',
                      items: ['Mr.', 'Mrs.', 'Ms.', 'Dr.']
                          .map(
                            (t) => DropdownMenuItem(value: t, child: Text(t)),
                          )
                          .toList(),
                      onChanged: (_) {},
                    ),
                  ],
                ),
              ),
              SizedBox(width: AppSizes.width(3)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      'First Name',
                      style: AppTextStyles.bodySmall,
                      color: AppColors.textDark,
                    ),
                    SizedBox(height: AppSizes.height(0.8)),
                    CustomTextField(
                      hintText: 'Ahmed',
                      fillColor: AppColors.offWhite,
                      borderColor: Colors.transparent,
                      focusedBorderColor: AppColors.darkBlue,
                      borderRadius: AppSizes.radius(3),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: AppSizes.height(1.5)),
          AppText(
            'Last Name',
            style: AppTextStyles.bodySmall,
            color: AppColors.textDark,
          ),
          SizedBox(height: AppSizes.height(0.8)),
          CustomTextField(
            hintText: 'Al-Rashid',
            fillColor: AppColors.offWhite,
            borderColor: Colors.transparent,
            focusedBorderColor: AppColors.darkBlue,
            borderRadius: AppSizes.radius(3),
          ),

          SizedBox(height: AppSizes.height(1.5)),
          AppText(
            'Email Address',
            style: AppTextStyles.bodySmall,
            color: AppColors.textDark,
          ),
          SizedBox(height: AppSizes.height(0.8)),
          CustomTextField(
            hintText: 'ahmed@example.com',
            prefixIcon: Icon(
              Icons.email_outlined,
              color: AppColors.grey,
              size: AppSizes.icon(2),
            ),
            keyboardType: TextInputType.emailAddress,
            fillColor: AppColors.offWhite,
            borderColor: Colors.transparent,
            focusedBorderColor: AppColors.darkBlue,
            borderRadius: AppSizes.radius(3),
          ),
          SizedBox(height: AppSizes.height(1.5)),
          AppText(
            'Phone Number',
            style: AppTextStyles.bodySmall,
            color: AppColors.textDark,
          ),
          SizedBox(height: AppSizes.height(0.8)),
          Row(
            children: [
              SizedBox(
                width: AppSizes.width(22),
                child: AppDropdown<String>(
                  hint: '+44',
                  items: ['+44', '+92', '+1', '+971']
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (_) {},
                ),
              ),
              SizedBox(width: AppSizes.width(3)),
              Expanded(
                child: CustomTextField(
                  hintText: '7700 900 123',
                  keyboardType: TextInputType.phone,
                  fillColor: AppColors.offWhite,
                  borderColor: Colors.transparent,
                  focusedBorderColor: AppColors.darkBlue,
                  borderRadius: AppSizes.radius(3),
                ),
              ),
            ],
          ),

          SizedBox(height: AppSizes.height(1.5)),
          AppText(
            'Nationality',
            style: AppTextStyles.bodySmall,
            color: AppColors.textDark,
          ),
          SizedBox(height: AppSizes.height(0.8)),
          AppDropdown<String>(
            hint: 'Pakistani',
            items: [
              'Pakistani',
              'British',
              'American',
              'Emirati',
            ].map((n) => DropdownMenuItem(value: n, child: Text(n))).toList(),
            onChanged: (_) {},
          ),

          SizedBox(height: AppSizes.height(1.5)),
          AppText(
            'Date Of Birth',
            style: AppTextStyles.bodySmall,
            color: AppColors.textDark,
          ),
          SizedBox(height: AppSizes.height(0.8)),
          AppDatePicker(hint: 'mm/dd/yyyy', onDateSelected: (_) {}),

          SizedBox(height: AppSizes.height(1.5)),
          AppText(
            'Passport Number',
            style: AppTextStyles.bodySmall,
            color: AppColors.textDark,
          ),
          SizedBox(height: AppSizes.height(0.8)),
          CustomTextField(
            hintText: 'e.g. 123456789',
            fillColor: AppColors.offWhite,
            borderColor: Colors.transparent,
            focusedBorderColor: AppColors.darkBlue,
            borderRadius: AppSizes.radius(3),
          ),

          SizedBox(height: AppSizes.height(1.5)),
          AppText(
            'Passport Expiry Date',
            style: AppTextStyles.bodySmall,
            color: AppColors.textDark,
          ),
          SizedBox(height: AppSizes.height(0.8)),
          AppDatePicker(hint: 'mm/dd/yyyy', onDateSelected: (_) {}),

          SizedBox(height: AppSizes.height(1.5)),
          AppText(
            'Issuing Country',
            style: AppTextStyles.bodySmall,
            color: AppColors.textDark,
          ),
          SizedBox(height: AppSizes.height(0.8)),
          AppDropdown<String>(
            hint: 'Qatar',
            items: [
              'Qatar',
              'Pakistan',
              'UAE',
              'UK',
            ].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
            onChanged: (_) {},
          ),
        ],
      ),
    );
  }
}
