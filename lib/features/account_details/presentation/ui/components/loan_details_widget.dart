import "dart:collection";

import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import 'package:fos_collection/core/constants/app_strings.dart';
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "../repayment_schedule_view.dart";
import "no_data_found_widget.dart";
import "table_widget.dart" as tableWidget;

class LoanDetailsWidget extends StatelessWidget {
  const LoanDetailsWidget({super.key, required this.accountDetailsEntity});
  final AccountDetailsEntity accountDetailsEntity;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kSize24),
      child: accountDetailsEntity.loanDetailsEntity != null
          ? SingleChildScrollView(
              child: Column(
                children: [
                  tableWidget.TableWidget(
                    keyValueHash:
                        accountDetailsEntity.loanDetailsEntity!.loanDetails(),
                    callBacksMap: getCallBacksMap(),
                  ),
                ],
              ),
            )
          : NoDataFoundWidget(),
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
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return RepaymentScheduleView(
        loanDetailsEntity: accountDetailsEntity.loanDetailsEntity,
      );
    }));
  }
}
