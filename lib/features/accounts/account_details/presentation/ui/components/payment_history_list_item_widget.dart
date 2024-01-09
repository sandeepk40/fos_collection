import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../../core/utils/date_time_helper.dart";
import "../../../domain/entities/payment_history_entity.dart";
import "../../bloc/account_details_bloc.dart";
import "column_data_widget.dart";

class PaymentHistoryListItemWidget extends StatelessWidget {
  const PaymentHistoryListItemWidget(
      {super.key, required this.itemEntity, required this.showPrintReceipt});
  final PaymentHistoryItemEntity itemEntity;
  final bool showPrintReceipt;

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
                      child: Text("${context.collectionCommonLocalization.receiptNumberText} ${itemEntity.receiptNo}",
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                  color: context
                                      .getColor(AppColor.primary_shadow_black),
                                  fontWeight: FontWeight.bold))),
                  Text(
                      "${DateTimeHelper.changeDateFormatPaymentHistory(itemEntity.paymentDate ?? "")}",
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
                          itemEntity.amount ?? 0.00)),
                ),
                Expanded(
                    child: ColumnDataWidget(
                        label: context.collectionCommonLocalization.modeText, data: itemEntity.paymentMode ?? "")),
                Expanded(
                    child: ColumnDataWidget(
                        label: context.allocatedAccountLocalization.mobileNumberText, data: itemEntity.mobileNo ?? ""))
              ],
            ),
            SizedBox(
              height: Constants.kPadding10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Visibility(
                  visible: showPrintReceipt,
                  child: Expanded(
                    child: InkWell(
                      onTap: () {
                        onPrintReceipt(context);
                      },
                      child: Text(
                        context.allocatedAccountLocalization.printReceiptText,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                              color: context.getColor(AppColor.secondary_blue),
                            ),
                      ),
                    ),
                  ),
                ),
                Visibility(
                  visible: showPrintReceipt,
                  child: SizedBox(
                    height: Constants.kPadding10,
                  ),
                ),
                Visibility(
                  visible: DateTimeHelper.checkDateWithinDays(
                      itemEntity.paymentDate ?? "",
                      kMaxDaysToShowResendReceipt),
                  child: Expanded(
                    child: InkWell(
                      onTap: () {
                        onResendReceipt(context);
                      },
                      child: Text(
                        context.allocatedAccountLocalization.resendReceiptText,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                              color: context.getColor(AppColor.secondary_blue),
                            ),
                      ),
                    ),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  void onPrintReceipt(BuildContext context) {}

  void onResendReceipt(BuildContext context) {
    context
        .read<AccountDetailsBloc>()
        .add(ResendReceiptEvent(paymentHistoryItemEntity: itemEntity));
  }
}
