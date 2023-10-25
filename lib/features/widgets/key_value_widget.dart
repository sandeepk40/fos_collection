import 'package:dls/assets/constants.dart';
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
                ? Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.w700, fontSize: Constants.kSize12)
                : Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
