import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/no_data_found_widget.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";

import "../../../../../core/constants/app_strings.dart";

class BureauHistoryWidget extends StatelessWidget {
  const BureauHistoryWidget({Key? key, required this.accountDetailsEntity})
      : super(key: key);
  final AccountDetailsEntity accountDetailsEntity;

  @override
  Widget build(BuildContext context) {
    return accountDetailsEntity.bureauHistoryEntity != null
        ? Padding(
            padding: EdgeInsets.all(Constants.kSize16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.only(bottom: Constants.kSize24),
                    child: Text("Bureau details as on  02 Apr 2023"),
                  ),
                  TableWidget(
                      keyValueHash: accountDetailsEntity.bureauHistoryEntity!
                          .getBureauHistoryData(),
                      callBacksMap: getCallBacksMap()),
                ],
              ),
            ),
          )
        : const NoDataFoundWidget();
  }

  Map<String, Map<int, void Function(BuildContext)>?>? getCallBacksMap() {
    Map<int, void Function(BuildContext)>? callBackMap =
        <int, void Function(BuildContext)>{};
    Map<String, Map<int, void Function(BuildContext)>?>? callBacksMap =
        <String, Map<int, void Function(BuildContext)>?>{};
    callBackMap.putIfAbsent(0, () => onViewTapAddress);
    callBackMap.putIfAbsent(0, () => onViewTapContact);
    callBacksMap.putIfAbsent(kBureauAddress, () => callBackMap);
    callBacksMap.putIfAbsent(kBureauContactDetails, () => callBackMap);
    return callBacksMap;
  }

  void onViewTapAddress(BuildContext context) {
    // Navigator.push(context, MaterialPageRoute(builder: (context) {
    //   return RepaymentScheduleView(
    //     loanDetailsEntity: accountDetailsEntity.loanDetailsEntity,
    //   );
    // }));
  }

  void onViewTapContact(BuildContext context) {}
}
