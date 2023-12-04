import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import 'package:fos_collection/core/constants/app_strings.dart';
import 'package:fos_collection/core/utils/common_utils.dart';
import 'package:fos_collection/features/account_details/domain/entities/payment_history_entity.dart';

class PaymentHistoryListWidget extends StatelessWidget {
  const PaymentHistoryListWidget({super.key, required this.entity});
  final AccountDetailsEntity entity;

  @override
  Widget build(BuildContext context) {
    return entity.paymentHistoryEntity != null
        ? ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: entity.paymentHistoryEntity!.payments?.length ?? 0,
            itemBuilder: (context, index) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  paymentHistoryListItemWidget(
                      context, entity.paymentHistoryEntity!.payments![index],
                      showPrintReceipt: index == 0),
                  const SizedBox(
                    height: Constants.kPadding16,
                  )
                ],
              );
            })
        : SizedBox();
  }

  Widget paymentHistoryListItemWidget(
      BuildContext context, PaymentHistoryItemEntity itemEntity,
      {bool? showPrintReceipt}) {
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
        padding: const EdgeInsets.all(Constants.kPadding8),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                    child: Text("$kReceiptNo ${itemEntity.receiptNo}",
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                                color: context
                                    .getColor(AppColor.primary_shadow_black),
                                fontWeight: FontWeight.bold))),
                Text("${itemEntity.receiptDate}",
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color:
                              context.getColor(AppColor.primary_shadow_black),
                        ))
              ],
            ),
            SizedBox(
              height: Constants.kBorderRadius10,
            ),
            Row(
              children: [
                columnDataWidget(
                    context,
                    kAmount,
                    CommonUtils.formatAmountWithCommas(
                        itemEntity.paymentAmount ?? 0.00)),
                columnDataWidget(context, kMode, "${itemEntity.paymentMode}"),
                columnDataWidget(context, kMobileNo, "${itemEntity.mobileNo}")
              ],
            ),
            Visibility(
                visible: showPrintReceipt ?? false,
                child: Row(
                  children: [
                    InkWell(
                      onTap: onPrintReceipt,
                      child: Text(
                        kPrintReceipt,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                              color: context.getColor(AppColor.secondary_blue),
                            ),
                      ),
                    ),
                    SizedBox(
                      height: Constants.kPadding10,
                    ),
                    InkWell(
                      onTap: onResendReceipt,
                      child: Text(
                        kResendReceipt,
                        style: Theme.of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                              color: context.getColor(AppColor.secondary_blue),
                            ),
                      ),
                    )
                  ],
                ))
          ],
        ),
      ),
    );
  }

  Widget columnDataWidget(BuildContext context, String label, String data) {
    return Column(
      children: [
        Text(label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: context.getColor(AppColor.primary_shadow_black),
                )),
        SizedBox(
          height: Constants.kPadding10,
        ),
        Text(data,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: context.getColor(AppColor.primary_shadow_black),
                ))
      ],
    );
  }

  void onPrintReceipt() {}

  void onResendReceipt() {}
}
