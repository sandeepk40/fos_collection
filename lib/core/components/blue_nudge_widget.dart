import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

class BlueNudgeWidget extends StatelessWidget {
  final String title;
  final IconData prefixIcon;
  final IconData? suffixIcon;
  final TextStyle? fontStyle;
  final double? textRightPadding;
  final double? textLeftPadding;
  final double? textTopPadding;
  final double? textBottomPadding;
  final double? width;
  final Color? backgroundColor;
  final Color? prefixIconColor;
  final double? prefixIconSize;

  const BlueNudgeWidget({
    required this.title,
    required this.prefixIcon,
    this.suffixIcon,
    this.fontStyle,
    this.textRightPadding,
    this.textLeftPadding,
    this.textTopPadding,
    this.textBottomPadding,
    this.width,
    this.backgroundColor,
    this.prefixIconColor,
    this.prefixIconSize,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: Constants.kPadding14),
      child: Container(
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(
              Constants.kBorderRadius10,
            ),
          ),
          color: backgroundColor ??
              context.getColor(
                AppColor.secondary_light_blue1,
              ),
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            textLeftPadding ?? Constants.kPadding14,
            textTopPadding ?? Constants.kPadding12,
            textRightPadding ?? Constants.kPadding14,
            textBottomPadding ?? Constants.kPadding12,
          ),
          child: Row(
            children: [
              Icon(
                  key: key,
                  prefixIcon,
                  size: prefixIconSize ?? Constants.kSize16,
                  color: prefixIconColor ??
                      context.getColor(AppColor.primary_red)),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(left: Constants.kPadding8),
                  child: Text(
                    title,
                    style: fontStyle ?? AppFonts.georamaMedium14,
                  ),
                ),
              ),
              Icon(
                  key: key,
                  suffixIcon,
                  size: Constants.kSize16,
                  color: context.getColor(AppColor.secondary_blue)),
            ],
          ),
        ),
      ),
    );
  }
}
