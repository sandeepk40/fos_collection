import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/material.dart";

import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/common_utils.dart";

class ConfirmButtonWidget extends StatelessWidget {
  final double? totalReceiptsAmount;
  final int? totalReceipts;
  final Function onConfirmClick;
  const ConfirmButtonWidget(
      {Key? key,
      this.totalReceiptsAmount = 0.0,
      this.totalReceipts = 0,
      required this.onConfirmClick})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: Constants.kPadding16),
      decoration: BoxDecoration(
        color: context.getColor(AppColor.secondary_light_blue2),
        borderRadius: BorderRadius.circular(Constants.kSize10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.13),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 0),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  "${CommonUtils.formatAmountWithCommas(totalReceiptsAmount ?? 0.0)}",
                  style: Theme.of(context)
                      .textTheme
                      .displayLarge!
                      .copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Text(
                "${context.dispositionAndDepositionLocalization.totalReceiptsText} ($totalReceipts)",
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
          FilledButtonWidget(
            title: context.dispositionAndDepositionLocalization.confirmText,
            width: Constants.kSize150,
            onButtonPress: () => onConfirmClick(),
          ),
        ],
      ),
    );
  }
}
