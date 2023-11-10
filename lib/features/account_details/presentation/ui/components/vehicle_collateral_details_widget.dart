import "package:dls/assets/constants.dart";
import "package:flutter/material.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/no_data_found_widget.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";
import 'package:fos_collection/features/account_details/domain/entities/account_details_entity.dart';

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
