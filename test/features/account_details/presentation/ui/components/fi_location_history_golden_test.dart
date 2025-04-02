import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_response_model.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/fi_location_history.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 0.5)},
  );
  List<FILocationHistory>? getFILocationHistoryList() {
    AccountDetailsEntity entity = AccountDetailsEntity(fILocationHistory: [
      FILocationHistory(latitude: 25.1436293, longitude: 77.006088),
      FILocationHistory(latitude: 17.341662, longitude: 78.488017),
      FILocationHistory(latitude: 25.1436293, longitude: 77.006088),
      FILocationHistory(latitude: 17.341662, longitude: 78.488017),
      FILocationHistory(latitude: 25.1436293, longitude: 77.006088),
      FILocationHistory(latitude: 17.341662, longitude: 78.488017),
      FILocationHistory(latitude: 25.1436293, longitude: 77.006088),
      FILocationHistory(latitude: 17.341662, longitude: 78.488017)
    ]);
    return entity.fILocationHistory ?? [];
  }

  testGoldens(
    "FI Location History Widget",
    (tester) async {
      builder
        ..addScenario(
          "FI Location History with data",
          SizedBox(
            height: 450,
            child: FILocationHistoryWidget(
              fILocationHistory: getFILocationHistoryList() ?? [],
            ),
          ),
        )
        ..addScenario(
          "FI Location History with data",
          SizedBox(
            height: 450,
            child: FILocationHistoryWidget(
              fILocationHistory: getFILocationHistoryList(),
            ),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "FI_Location_History_Widget");
    },
  );
}
