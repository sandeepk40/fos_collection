import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";

import "../../../../../core/constants/app_strings.dart";
import "no_data_found_widget.dart";
import "payment_history_list_widget.dart";
import "table_widget.dart";

class PaymentHistoryWidget extends StatelessWidget {
  const PaymentHistoryWidget({super.key, required this.accountDetailsEntity});
  final AccountDetailsEntity accountDetailsEntity;
  @override
  Widget build(BuildContext context) {
    return accountDetailsEntity.paymentHistoryEntity != null
        ? accountDetailsEntity.paymentHistoryEntity?.isLoading ?? false
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  children: [
                    PaymentHistoryListWidget(
                        accountDetailsEntity: accountDetailsEntity),
                    SizedBox(height: Constants.kPadding4),
                    TableWidget(
                      keyValueHash: accountDetailsEntity.paymentHistoryEntity!
                          .paymentHistoryDetails()!,
                    )
                  ],
                ),
              )
        : NoDataFoundWidget();
  }

  Map<String, Map<int, void Function(BuildContext)>?>? getCallBacksMap() {
    Map<int, void Function(BuildContext)>? callBackMap =
        <int, void Function(BuildContext)>{};
    Map<String, Map<int, void Function(BuildContext)>?>? callBacksMap =
        <String, Map<int, void Function(BuildContext)>?>{};
    callBackMap.putIfAbsent(0, () => onViewTap);
    callBacksMap.putIfAbsent(kSOA, () => callBackMap);
    return callBacksMap;
  }

  void onViewTap(BuildContext context) {
    if (accountDetailsEntity.isOffline ?? false) {
      return;
    }
  }
}
