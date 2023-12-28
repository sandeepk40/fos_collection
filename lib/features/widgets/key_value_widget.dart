import "package:dls/colors/app_colors.dart";
import "package:dls/fonts/app_fonts.dart";
import "package:flutter/material.dart";

class KeyValueWidget extends StatelessWidget {
  const KeyValueWidget(
    this.keyData,
    this.value, {
    super.key,
    this.isBold = false,
    this.color = AppColors.primaryDarkGrey,
    this.fontWeight = FontWeight.w400,
  });

  final String keyData;
  final String value;
  final bool isBold;
  final Color color;
  final FontWeight fontWeight;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: keyData,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          TextSpan(
            text: value,
            style: isBold
                ? AppFonts.georamaRegular12.copyWith(
                    fontWeight: FontWeight.w700,
                    color: color,
                  )
                : AppFonts.georamaRegular12.copyWith(
                    fontWeight: fontWeight,
                  ),
          ),
        ],
      ),
    );
  }
}
