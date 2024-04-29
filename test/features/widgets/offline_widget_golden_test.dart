import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/common/components/contact_address_widget.dart";
import "package:fos_collection/features/widgets/offline_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "package:storage/storage_manager.dart";

import "../common/testable_widget_wrapper.dart";


void main() {
  late GoldenBuilder builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );


  Widget buildAddressWidget({String? contactAddressText}) {
    return OfflineWidget(
        subTitle: "Test off line",
        localStorage: Storage.secureManager);
  }

  testGoldens(
    "offline widget ",
        (tester) async {
      builder
        ..addScenario(
          "offline widget",
          buildAddressWidget(),
        );

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "offline_widget_golden_test");
    },
  );
}
