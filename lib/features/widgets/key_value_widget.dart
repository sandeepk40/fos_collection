import 'package:flutter/material.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/core/constants/app_sizes.dart';
import 'package:fos_collection/core/styles/app_styles.dart';

class KeyValueWidget extends StatelessWidget {
  final String keyData;
  final String value;
  final bool isBold;

  const KeyValueWidget(
    this.keyData,
    this.value, {
    super.key,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: keyData,
            style: textStyleRegularW400(kTextColorPrimary, size12),
          ),
          TextSpan(
            text: value,
            style: isBold
                ? textStyleRegularW700(kTextColorPrimary, size12)
                : textStyleRegularW400(kTextColorPrimary, size12),
          ),
        ],
      ),
    );
  }
}
