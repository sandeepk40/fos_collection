import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:permission_handler/permission_handler.dart"
    as permission_package;
import "../../../../../../core/constants/app_constants.dart";
import "../../../../../../core/extensions/collection_localization_extension.dart";
import "../../../../../../core/utils/common_utils.dart";
import "../../../../../../core/utils/date_time_helper.dart";
import "../../../../../../core/utils/toast_helper.dart";
import "../../../../allocated_accounts/allocated_accounts_constants.dart";
import "../../../domain/entities/payment_history_entity.dart";
import "../../bloc/account_details_bloc.dart";
import "column_data_widget.dart";

class PaymentHistoryListItemWidget extends StatefulWidget {
  PaymentHistoryListItemWidget({
    super.key,
    required this.showViewReceipt,
    required this.paymentHistoryEntity,
    required this.itemEntity,
    required this.showPrintReceipt,
    required this.printData,
    required this.viewReceiptCallback,
  });
  final PaymentHistoryItemEntity itemEntity;
  final bool showPrintReceipt;
  final Function(PaymentHistoryItemEntity, PaymentHistoryEntity) printData;
  final PaymentHistoryEntity paymentHistoryEntity;
  final bool showViewReceipt;
  final Function(PaymentHistoryItemEntity) viewReceiptCallback;

  @override
  State<PaymentHistoryListItemWidget> createState() =>
      _PaymentHistoryListItemWidgetState();
}

class _PaymentHistoryListItemWidgetState
    extends State<PaymentHistoryListItemWidget> {
  Future<bool> askPermission(BuildContext context) async {
    List<permission_package.Permission> permissions = [];
    permissions.add(permission_package.Permission.bluetoothScan);
    permissions.add(permission_package.Permission.bluetoothConnect);

    Map<permission_package.Permission, permission_package.PermissionStatus>
        statuses = await permissions.request();

    if (statuses.entries.first.value.isGranted == true) {
      widget.printData(widget.itemEntity, widget.paymentHistoryEntity);
    }
    return true;
  }

  String getMaskedNumber(String mobileNo) {
    if (RegExp(AllocatedAccountsConstants.kMobileNumberRegXText)
        .hasMatch(mobileNo)) {
      return "${context.collectionCommonLocalization.maskedPlaceHolder}${mobileNo.substring(6)}";
    }
    return mobileNo;
  }

  @override
  Widget build(BuildContext context) {
    bool isEnablePrintReceipt = enablePrintReceipt(widget.itemEntity);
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
                Expanded(
                    child: ColumnDataWidget(
                  label: context.allocatedAccountLocalization.mobileNumberText,
                  data: getMaskedNumber(widget.itemEntity.mobileNo ?? ""),
                ))
              ],
            ),
            SizedBox(
              height: Constants.kPadding10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Visibility(
                  visible: (widget.showPrintReceipt &&
                      Theme.of(context).platform == TargetPlatform.android),
                  child: Expanded(
                    child: InkWell(
                      onTap: widget.itemEntity.isReceiptPrintable == false
                          ? () {
                              if (isEnablePrintReceipt == true) {
                                if (widget.itemEntity.hasError ?? false) {
                                  ToastHelper.showToastMessage(
                                      message: context
                                          .dispositionAndDepositionLocalization
                                          .remove_err_receipt_error_msg);
                                } else {
                                  askPermission(context);
                                }
                              }
                            }
                          : null,
                      child: Text(
                        context.allocatedAccountLocalization.printReceiptText,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                              color: context.getColor(((isEnablePrintReceipt) &&
                                      (widget.itemEntity.isReceiptPrintable ==
                                          false))
                                  ? AppColor.secondary_blue
                                  : AppColor.primary_light_grey1),
                            ),
                      ),
                    ),
                  ),
                ),
                Visibility(
                  visible: widget.showPrintReceipt,
                  child: SizedBox(
                    height: Constants.kPadding10,
                  ),
                ),
                Visibility(
                  visible: (widget.showViewReceipt &&
                      (widget.itemEntity.receiptNo?.length == 12 ||
                          widget.itemEntity.receiptNo?.length == 13)),
                  child: Expanded(
                    child: InkWell(
                      onTap: () {
                        widget.viewReceiptCallback(widget.itemEntity);
                      },
                      child: Text(
                        context.allocatedAccountLocalization.viewReceiptText,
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
                  visible: (widget.showViewReceipt),
                  child: SizedBox(
                    height: Constants.kPadding10,
                  ),
                ),
                Visibility(
                  visible: DateTimeHelper.checkDateWithinDays(
                          widget.itemEntity.paymentDate ?? "",
                          kMaxDaysToShowResendReceipt) &&
                      (widget.itemEntity.receiptNo?.length == 12 ||
                          widget.itemEntity.receiptNo?.length == 13),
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

  void onResendReceipt(BuildContext context) {
    context
        .read<AccountDetailsBloc>()
        .add(ResendReceiptEvent(paymentHistoryItemEntity: widget.itemEntity));
  }

  bool enablePrintReceipt(PaymentHistoryItemEntity itemEntity) {
    if (itemEntity.paymentDate == null) {
      return false;
    } else {
      DateTime thirtyDaysFromNow =
          DateTime.now().subtract(Duration(days: kNextOneMonth));
      bool isReceiptDateLesserThan30Days =
          DateTime.parse(itemEntity.paymentDate!).isAfter(thirtyDaysFromNow);
      bool isPaymentModePrintEligible = kShowPrintReceiptModes.any((mode) =>
          mode.toLowerCase() == itemEntity.paymentMode?.toLowerCase());
      return isReceiptDateLesserThan30Days && isPaymentModePrintEligible;
    }
  }
}
