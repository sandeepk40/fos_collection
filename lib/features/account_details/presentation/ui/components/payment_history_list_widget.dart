import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import 'package:fos_collection/core/constants/app_strings.dart';
import 'package:fos_collection/core/utils/common_utils.dart';
import 'package:fos_collection/features/account_details/domain/entities/payment_history_entity.dart';

class PaymentHistoryListWidget extends StatelessWidget {
  const PaymentHistoryListWidget(
      {super.key, required this.accountDetailsEntity});
  final AccountDetailsEntity accountDetailsEntity;

  @override
  Widget build(BuildContext context) {
    return accountDetailsEntity.paymentHistoryEntity != null
        ? ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount:
                accountDetailsEntity.paymentHistoryEntity!.payments?.length ??
                    0,
            itemBuilder: (context, index) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  paymentHistoryListItemWidget(
                      context,
                      accountDetailsEntity
                          .paymentHistoryEntity!.payments![index],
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
        padding: const EdgeInsets.all(Constants.kPadding10),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: Constants.kPadding10),
              child: Row(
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
                  Text("${itemEntity.paymentDate}",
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
                  child: columnDataWidget(
                      context,
                      kAmount,
                      CommonUtils.formatAmountWithCommas(
                          itemEntity.amount ?? 0.00)),
                ),
                Expanded(
                    child: columnDataWidget(
                        context, kMode, "${itemEntity.paymentMode}")),
                Expanded(
                    child: columnDataWidget(
                        context, kMobileNo, "${itemEntity.mobileNo}"))
              ],
            ),
            SizedBox(
              height: Constants.kPadding10,
            ),
            Visibility(
                visible: showPrintReceipt ?? false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          onPrintReceipt(context);
                        },
                        child: Text(
                          kPrintReceipt,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                color:
                                    context.getColor(AppColor.secondary_blue),
                              ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: Constants.kPadding10,
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          onResendReceipt(context);
                        },
                        child: Text(
                          kResendReceipt,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                color:
                                    context.getColor(AppColor.secondary_blue),
                              ),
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
      crossAxisAlignment: CrossAxisAlignment.start,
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

  void onPrintReceipt(BuildContext context) {}

  void onResendReceipt(BuildContext context) {}
}
