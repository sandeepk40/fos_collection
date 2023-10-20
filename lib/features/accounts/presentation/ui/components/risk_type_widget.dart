import 'package:flutter/material.dart';
import 'package:dls/colors/app_color.dart';
import 'package:dls/widgets/tags/offer_tag_widget.dart';
import 'package:fos_collection/core/constants/app_strings.dart';
import 'package:fos_collection/features/accounts/domain/entities/account_listing_entity.dart';

class RiskTypeWidget extends StatelessWidget {
  final Color color;
  final String title;
  final Alignment alignment;
  final bool isCCReffered;
  final RiskTypeEnum? riskTypeEnum;

  const RiskTypeWidget({
    super.key,
    required this.color,
    required this.title,
    this.alignment = Alignment.centerRight,
    this.isCCReffered = false,
    this.riskTypeEnum = RiskTypeEnum.none,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        riskTypeEnum == RiskTypeEnum.none
            ? SizedBox()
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
        isCCReffered
            ? const OfferTagWidget(
                text: kCcReffered,
                statusFillColor: AppColor.primary_black,
                // isLeftClip: true,
              )
            : const SizedBox()
      ],
    );
  }
}
