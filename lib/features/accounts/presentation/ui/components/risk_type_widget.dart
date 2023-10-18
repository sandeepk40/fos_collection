import 'package:flutter/material.dart';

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
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(color: color)),
                  const TextSpan(text: ' '),
                  TextSpan(
                    text: title,
                    style: Theme.of(context)
                        .textTheme
                        .labelMedium
                        ?.copyWith(color: color),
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
