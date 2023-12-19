import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "../../../domain/entities/collateral_details_entity.dart";
import "no_data_found_widget.dart";
import "table_widget.dart";

class VehicleCollateralDetailsWidget extends StatelessWidget {
  const VehicleCollateralDetailsWidget(
      {super.key, required this.collateralDetailsEntity});
  final CollateralDetailsEntity? collateralDetailsEntity;

  @override
  Widget build(BuildContext context) {
    return collateralDetailsEntity != null
        ? Padding(
            padding: const EdgeInsets.all(Constants.kSize24),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  TableWidget(
                    keyValueHash: collateralDetailsEntity!.getVehicleDetails(),
                  ),
                ],
              ),
            ),
          )
        : NoDataFoundWidget();
  }
}
