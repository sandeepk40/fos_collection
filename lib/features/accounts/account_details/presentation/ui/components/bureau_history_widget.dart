import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "../../../../../../core/constants/app_route.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/bureau_history_entity.dart";
import "no_data_found_widget.dart";
import "table_widget.dart";
import "../bureau_address_view.dart";
import "../bureau_contact_number_view.dart";

class BureauHistoryWidget extends StatelessWidget {
  const BureauHistoryWidget({Key? key, required this.bureauHistoryEntity})
      : super(key: key);
  final BureauHistoryEntity? bureauHistoryEntity;
  @override
  Widget build(BuildContext context) {
    return bureauHistoryEntity != null
        ? Padding(
            padding: EdgeInsets.all(Constants.kSize16),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: EdgeInsets.only(bottom: Constants.kSize24),
                      child: Text(
                        "Bureau details as on ${bureauHistoryEntity?.bureauAsOnDate}",
                        style: Theme.of(context).textTheme.bodySmall,
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ),
                  TableWidget(
                      keyValueHash: bureauHistoryEntity!.getBureauHistoryData(),
                      callBacksMap: getCallBacksMap()),
                ],
              ),
            ),
          )
        : const NoDataFoundWidget();
  }

  Map<String, Map<int, void Function(BuildContext)>?>? getCallBacksMap() {
    Map<int, void Function(BuildContext)>? callBackMapAddress =
        <int, void Function(BuildContext)>{};
    Map<int, void Function(BuildContext)>? callBackMapContact =
        <int, void Function(BuildContext)>{};
    Map<String, Map<int, void Function(BuildContext)>?>? callBacksMap2 =
        <String, Map<int, void Function(BuildContext)>?>{};
    callBackMapAddress.putIfAbsent(0, () => onViewTapAddress);
    callBackMapContact.putIfAbsent(0, () => onViewTapContact);
    callBacksMap2.putIfAbsent(kBureauAddress, () => callBackMapAddress);
    callBacksMap2.putIfAbsent(kBureauContactDetails, () => callBackMapContact);
    return callBacksMap2;
  }

  void onViewTapAddress(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(
      settings: RouteSettings(name: AppRouteNames.bureauAddressScreen),
      builder: (context) {
      return BureauAddressView(
        bureauAddressEntity: bureauHistoryEntity?.bureauAddress,
      );
    }));
  }

  void onViewTapContact(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(
      settings: RouteSettings(name: AppRouteNames.bureauContactNumberScreen),
      builder: (context) {
      return BureauContactNumberView(
        bureauContactDetailsEntity: bureauHistoryEntity?.bureauContactDetails,
      );
    }));
  }
}
