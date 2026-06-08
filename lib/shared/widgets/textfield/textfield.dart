import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:umrahhub/utils/constants/colors.dart';
import 'package:umrahhub/utils/constants/text_styles.dart';
import 'package:umrahhub/utils/device/responsive.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final bool obscureText;
  final Widget? prefixIcon;
  final double? height;
  final double? width;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onSubmitted;
  final int? maxLines;
  final int? minLines;
  final bool enabled;
  final Color? fillColor;
  final Color? borderColor;
  final Color? focusedBorderColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final VoidCallback? onSuffixTap;
  final EdgeInsetsGeometry? prefixPadding;
  final EdgeInsetsGeometry? suffixPadding;
  final TextStyle? hintTextStyle;
  final String? labelText;
  final TextStyle? labelStyle;
  final bool readOnly;
  final VoidCallback? onTap;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final List<TextInputFormatter>? inputFormatters;
  final TextCapitalization textCapitalization;
  final List<String>? autofillHints;
  final VoidCallback? onEditingComplete;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.height,
    this.keyboardType,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onSubmitted,
    this.maxLines = 1,
    this.minLines,
    this.enabled = true,
    this.fillColor,
    this.borderColor,
    this.focusedBorderColor,
    this.borderRadius,
    this.contentPadding,
    this.onSuffixTap,
    this.width,
    this.prefixPadding,
    this.hintTextStyle,
    this.labelText,
    this.labelStyle,
    this.suffixPadding,
    this.readOnly = false,
    this.onTap,
    this.focusNode, // NEW
    this.textInputAction,
    this.inputFormatters,
    this.textCapitalization = TextCapitalization.none,
    this.autofillHints,
    this.onEditingComplete,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (labelText != null) ...[
          Text(
            labelText!,
            style:
                labelStyle ??
                AppTextStyles.body.copyWith(
                  color: AppColors.green,
                  fontWeight: FontWeight.w600,
                  fontSize: AppSizes.font(11),
                ),
          ),
          SizedBox(height: AppSizes.height(1)),
        ],
        SizedBox(
          height: height,
          width: width,
          child: Theme(
            data: Theme.of(context).copyWith(
              textSelectionTheme: TextSelectionThemeData(
                selectionHandleColor: AppColors.green,
              ),
            ),
            child: TextFormField(
              controller: controller,
              keyboardType: keyboardType,
              obscureText: obscureText,
              validator: validator,
              onChanged: onChanged,
              onFieldSubmitted: onSubmitted,
              maxLines: maxLines,
              minLines: minLines,
              enabled: enabled,
              readOnly: readOnly,
              cursorColor: AppColors.green,
              onTap: onTap,
              inputFormatters: inputFormatters,
              focusNode: focusNode,
              textCapitalization: textCapitalization,
              autofillHints: autofillHints,
              onEditingComplete: onEditingComplete,
              style: TextStyle(
                fontSize: AppSizes.font(12),
                color: AppColors.black,
              ),
              textAlignVertical: TextAlignVertical.center,
              decoration: InputDecoration(
                errorStyle: TextStyle(fontSize: AppSizes.font(10), height: 1.2),
                errorMaxLines: 1,
                isDense: true,
                // constraints: height != null ? BoxConstraints(maxHeight: height!) : null,
                isCollapsed: false,
                hintText: hintText,
                hintStyle:
                    hintTextStyle ??
                    TextStyle(
                      fontSize: AppSizes.font(12),
                      color: AppColors.grey,
                    ),
                prefixIcon: prefixIcon != null
                    ? Padding(
                        padding:
                            prefixPadding ??
                            AppSizes.paddingOnly(left: 1, right: 2),
                        child: prefixIcon,
                      )
                    : null,
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 40,
                  minHeight: 40,
                ),
                suffixIcon: suffixIcon != null
                    ? GestureDetector(
                        onTap: onSuffixTap,
                        child: Padding(
                          padding:
                              suffixPadding ?? AppSizes.paddingOnly(right: 2),
                          child: suffixIcon,
                        ),
                      )
                    : null,
                suffixIconConstraints: const BoxConstraints(
                  minWidth: 40,
                  minHeight: 40,
                ),
                filled: true,
                fillColor: fillColor ?? Colors.white,
                contentPadding:
                    contentPadding ??
                    EdgeInsets.symmetric(
                      horizontal: AppSizes.width(2),
                      vertical: AppSizes.height(2),
                    ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    borderRadius ?? AppSizes.radius(8),
                  ),
                  borderSide: BorderSide(
                    color: borderColor ?? AppColors.white,
                    width: 2,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    borderRadius ?? AppSizes.radius(8),
                  ),
                  borderSide: BorderSide(
                    color: borderColor ?? AppColors.grey,
                    width: 1.5,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    borderRadius ?? AppSizes.radius(8),
                  ),
                  borderSide: BorderSide(
                    color: focusedBorderColor ?? AppColors.green,
                    width: 1,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    borderRadius ?? AppSizes.radius(8),
                  ),
                  borderSide: const BorderSide(
                    color: Color(0xFFEF4444),
                    width: 1.5,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    borderRadius ?? AppSizes.radius(8),
                  ),
                  borderSide: const BorderSide(
                    color: Color(0xFFEF4444),
                    width: 2,
                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    borderRadius ?? AppSizes.radius(8),
                  ),
                  borderSide: BorderSide(
                    color: borderColor ?? AppColors.white,
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
