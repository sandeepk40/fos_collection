import 'package:dls/fonts/app_fonts.dart';
import 'package:flutter/material.dart';

class KeyValueWidget extends StatelessWidget {
  const KeyValueWidget(
    this.keyData,
    this.value, {
    super.key,
    this.isBold = false,
  });

  final String keyData;
  final String value;
  final bool isBold;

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
                ? AppFonts.georamaRegular12
                    .copyWith(fontWeight: FontWeight.w700)
                : AppFonts.georamaRegular12,
          ),
        ],
      ),
    );
  }
}
