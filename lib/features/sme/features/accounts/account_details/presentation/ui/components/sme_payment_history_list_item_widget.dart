import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../../../core/utils/common_utils.dart";
import "../../../../../../../../core/utils/date_time_helper.dart";
import "../../../../../../../accounts/account_details/domain/entities/payment_history_entity.dart";
import "../../../../../../../accounts/account_details/presentation/ui/components/column_data_widget.dart";
import "../../../../../../../accounts/allocated_accounts/allocated_accounts_constants.dart";

class SmePaymentHistoryListItemWidget extends StatefulWidget {
  SmePaymentHistoryListItemWidget({
    super.key,
    required this.paymentHistoryEntity,
    required this.itemEntity,
  });
  final PaymentHistoryItemEntity itemEntity;
  final PaymentHistoryEntity paymentHistoryEntity;

  @override
  State<SmePaymentHistoryListItemWidget> createState() =>
      _PaymentHistoryListItemWidgetState();
}

class _PaymentHistoryListItemWidgetState
    extends State<SmePaymentHistoryListItemWidget> {
  String getMaskedNumber(String mobileNo) {
    if (RegExp(AllocatedAccountsConstants.kMobileNumberRegXText)
        .hasMatch(mobileNo)) {
      return "${context.collectionCommonLocalization.maskedPlaceHolder}${mobileNo.substring(6)}";
    }
    return mobileNo;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Constants.kBorderRadius4),
        boxShadow: [
          BoxShadow(
            color: context
                .getColor(AppColor.primary_background_white)
                .withOpacity(0.1),
            blurRadius: Constants.kBorderRadius10,
          ),
        ],
        border: Border.all(
            color: context.getColor(
          AppColor.primary_light_grey1,
        )),
      ),
      child: Padding(
        padding: const EdgeInsets.all(Constants.kPadding10),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: Constants.kPadding10),
              child: Row(
                children: [
                  Expanded(
                      child: Text(
                          "${context.collectionCommonLocalization.receiptNumberText} ${widget.itemEntity.receiptNo}",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                  color: context
                                      .getColor(AppColor.primary_shadow_black),
                                  fontWeight: FontWeight.bold))),
                  Text(
                      "${DateTimeHelper.changeDateFormat(widget.itemEntity.paymentDate, dateFormat: DateFormater.yyyyMMddHHmmss)}",
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color:
                                context.getColor(AppColor.primary_shadow_black),
                          ))
                ],
              ),
            ),
            Divider(
              color: context.getColor(AppColor.primary_light_grey1),
              thickness: 1,
              height: 1,
            ),
            SizedBox(
              height: Constants.kBorderRadius10,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: ColumnDataWidget(
                      label: context.allocatedAccountLocalization.amountText,
                      data: CommonUtils.formatAmountWithCommas(
                          widget.itemEntity.amount ?? 0.00)),
                ),
                Expanded(
                    child: ColumnDataWidget(
                        label: context.collectionCommonLocalization.modeText,
                        data: widget.itemEntity.paymentMode ?? "")),
              ],
            ),
            SizedBox(
              height: Constants.kPadding10,
            ),
          ],
        ),
      ),
    );
  }
}
