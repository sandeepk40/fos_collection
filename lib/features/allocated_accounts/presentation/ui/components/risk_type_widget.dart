import 'package:flutter/material.dart';
import 'package:dls/colors/app_color.dart';
import 'package:dls/widgets/tags/offer_tag_widget.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart';
import 'package:localization/localization.dart';

class RiskTypeWidget extends StatelessWidget {
  const RiskTypeWidget({
    super.key,
    required this.color,
    required this.title,
    this.isCCReferred = false,
    this.riskTypeEnum = RiskType.none,
  });

  final Color color;
  final String title;
  final bool isCCReferred;
  final RiskType riskTypeEnum;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        riskTypeEnum == RiskType.none
            ? const SizedBox()
            : Text.rich(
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
        isCCReferred
            ? OfferTagWidget(
                text: getTranslated(context, "is_cc_referred"),
                statusFillColor: AppColor.primary_black,
                // isLeftClip: true,
              )
            : const SizedBox()
      ],
    );
  }
}
