import "dart:collection";

import "package:dls/assets/constants.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import 'package:fos_collection/core/constants/app_strings.dart';
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "../repayment_schedule_view.dart";
import "table_widget.dart" as tableWidget;

class LoanDetailsWidget extends StatelessWidget {
  const LoanDetailsWidget({super.key, required this.accountDetailsEntity});
  final AccountDetailsEntity accountDetailsEntity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kSize16),
      child: SingleChildScrollView(
        child: Column(
          children: [
            if (accountDetailsEntity.loanDetailsEntity != null)
              tableWidget.TableWidget(
                keyValueHash:
                    accountDetailsEntity.loanDetailsEntity!.loanDetails(),
                callBacksMap: getCallBacksMap(),
              ),
          ],
        ),
      ),
    );
  }

  Map<String, Map<int, void Function(BuildContext)>?>? getCallBacksMap() {
    Map<int, void Function(BuildContext)>? callBackMap =
        <int, void Function(BuildContext)>{};
    Map<String, Map<int, void Function(BuildContext)>?>? callBacksMap =
        <String, Map<int, void Function(BuildContext)>?>{};
    callBackMap.putIfAbsent(0, () => onViewTap);
    callBacksMap.putIfAbsent(kRepaymentScheduleView, () => callBackMap);
    return callBacksMap;
  }

  void onViewTap(BuildContext context) {
    if (kDebugMode) {
      print("onViewTap clicked...");
      Navigator.push(context, MaterialPageRoute(builder: (context) {
        return RepaymentScheduleView(
          loanDetailsEntity: accountDetailsEntity.loanDetailsEntity,
        );
      }));
    }
  }
}
