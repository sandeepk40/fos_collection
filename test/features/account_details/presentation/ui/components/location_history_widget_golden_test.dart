import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/location_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/location_history_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 0.5)},
  );
  LocationHistoryEntity? getLocationHistoryDetails() {
    return LocationHistoryEntity(
      lastVisitedAddress: LocationHistoryDetailsEntity(),
      lastReceiptGenerationAddress: LocationHistoryDetailsEntity()
    );
  }

  testGoldens(
    "Location History",
    (tester) async {
      builder
        ..addScenario(
          "Location History with data",
          SizedBox(
            height: 450,
            child: LocationHistoryWidget(
              locationHistoryEntity: getLocationHistoryDetails(),
            ),
          ),
        )
        ..addScenario(
          "Location History without data",
          SizedBox(
            height: 450,
            child: LocationHistoryWidget(
              locationHistoryEntity: null,
            ),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "location_history_golden_test");
    },
  );
}
