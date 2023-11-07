import "dart:collection";

import "package:dls/assets/constants.dart";
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import 'package:fos_collection/core/constants/app_strings.dart';
import "table_widget.dart" as tableWidget;

class LoanDetailsWidget extends StatelessWidget {
  const LoanDetailsWidget({super.key, required this.loanDetailsTableData});
  final LinkedHashMap<String, List<tableWidget.TableCell>>?
      loanDetailsTableData;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(Constants.kSize24),
      child: SingleChildScrollView(
        child: Column(
          children: [
            tableWidget.TableWidget(
              keyValueHash: loanDetailsTableData!,
              callBacksMap: getCallBacksMap(),
            ),
          ],
        ),
      ),
    );
  }

  Map<String, Map<int, void Function()>?>? getCallBacksMap() {
    Map<int, void Function()>? callBackMap = <int, void Function()>{};
    Map<String, Map<int, void Function()>?>? callBacksMap =
        <String, Map<int, void Function()>?>{};
    callBackMap.putIfAbsent(0, () => onViewTap);
    callBacksMap.putIfAbsent(kRepaymentScheduleView, () => callBackMap);
    return callBacksMap;
  }

  void onViewTap() {
    if (kDebugMode) {
      print("onViewTap clicked...");
    }
  }
}
