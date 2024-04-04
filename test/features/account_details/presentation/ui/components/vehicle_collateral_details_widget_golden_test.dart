import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/collateral_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/vehicle_collateral_details_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );
  CollateralDetailsEntity? getVehicleDetails() {
    AccountDetailsEntity entity = AccountDetailsEntity(
        collateralDetailsEntity: CollateralDetailsEntity());
    return entity.collateralDetailsEntity;
  }

  testGoldens(
    "Vehicle/Collateral Details",
    (tester) async {
      builder.addScenario(
        "Vehicle/Collateral",
        VehicleCollateralDetailsWidget(
          collateralDetailsEntity: getVehicleDetails(),
        ),
      );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "vehicle_collateral_golden_test");
    },
  );
}
