import 'package:flutter/material.dart';
import 'package:fos_collection/core/constants/app_sizes.dart';
import 'package:fos_collection/core/styles/app_styles.dart';

class RiskTypeWidget extends StatelessWidget {
  final Color color;
  final String title;
  final Alignment alignment;
  const RiskTypeWidget({
    super.key,
    required this.color,
    required this.title,
    this.alignment = Alignment.centerRight,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Expanded(
          child: Align(
            alignment: alignment,
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '•',
                    style: textStyleRegularW600(color, size16),
                  ),
                  const TextSpan(text: ' '),
                  TextSpan(
                    text: title,
                    style: textStyleRegularW600(color, size12),
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
