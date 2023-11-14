import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "no_data_found_widget.dart";
import "table_widget.dart";
import '../../../domain/entities/account_details_entity.dart';

class VehicleCollateralDetailsWidget extends StatelessWidget {
  const VehicleCollateralDetailsWidget(
      {super.key, required this.accountDetailsEntity});
  final AccountDetailsEntity accountDetailsEntity;

  @override
  Widget build(BuildContext context) {
    return accountDetailsEntity.collateralDetailsEntity != null
        ? Padding(
            padding: const EdgeInsets.all(Constants.kSize24),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TableWidget(
                    keyValueHash: accountDetailsEntity.collateralDetailsEntity!
                        .getVehicleDetails(),
                  ),
                ],
              ),
            ),
          )
        : NoDataFoundWidget();
  }
}
