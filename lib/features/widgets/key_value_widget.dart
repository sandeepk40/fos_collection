import 'package:dls/assets/constants.dart';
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
            style: Theme.of(context).textTheme.bodySmall,
          ),
          TextSpan(
            text: value,
            style: isBold
                ? Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.w700, fontSize: Constants.kSize12)
                : Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
