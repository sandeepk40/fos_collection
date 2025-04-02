import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:url_launcher/url_launcher.dart";
import "../../../../../../core/constants/app_strings.dart";
import "../../../domain/entities/collateral_details_entity.dart";
import "../../bloc/account_details_bloc.dart";
import "no_data_found_widget.dart";
import "table_widget.dart";

class VehicleCollateralDetailsWidget extends StatelessWidget {
  const VehicleCollateralDetailsWidget(
      {super.key, required this.collateralDetailsEntity,this.isOffline});
  final CollateralDetailsEntity? collateralDetailsEntity;
  final bool? isOffline;

  @override
  Widget build(BuildContext context) {
    return collateralDetailsEntity != null
        ? Padding(
            padding: const EdgeInsets.all(Constants.kSize24),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TableWidget(
                    keyValueHash: collateralDetailsEntity!
                        .getVehicleDetails(isOffline: isOffline ?? false),
                    callBacksMap: getCallBacksMap(),
                    isOffline: isOffline ?? false,
                  ),
                ],
              ),
            ),
          )
        : NoDataFoundWidget();
  }

  Map<String, Map<int, void Function(BuildContext)>?>? getCallBacksMap() {
    Map<String, Map<int, void Function(BuildContext)>?>? callBacksMap =
    <String, Map<int, void Function(BuildContext)>?>{};
    Map<int, void Function(BuildContext)>? onRcUpdateCallBackMap =
    <int, void Function(BuildContext)>{};
    onRcUpdateCallBackMap.putIfAbsent(1, () => onClickRCUpdate);
    callBacksMap.putIfAbsent(kRCUpdated, () => onRcUpdateCallBackMap);
    return callBacksMap;
  }
  void onClickRCUpdate(BuildContext context) {
    launchPDDUrl(context);
  }
  Future<void> launchPDDUrl(BuildContext context) async {
    String? pdd = await context.read<AccountDetailsBloc>().getPDDUrl() ?? "";
    if (pdd!.isNotEmpty) {
      String redirectUri = pdd;
      var parsedUrl = Uri.parse(redirectUri);
      if (await canLaunchUrl(parsedUrl)) {
        await launchUrl(parsedUrl, mode: LaunchMode.externalApplication);
      }
    } else {
      return;
    }
  }

}
