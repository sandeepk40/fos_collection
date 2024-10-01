import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/legal_history_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/legal_history_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;
  LegalHistoryEntity legalHistoryEntityTrue =
      LegalHistoryEntity(legalInitiated: true);
  LegalHistoryEntity legalHistoryEntityFalse =
      LegalHistoryEntity(legalInitiated: false);
  setUp(
    () {
      builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1);
    },
  );

  testGoldens(
    "Legal History Widget",
    (tester) async {
      builder
        ..addScenario(
            "Legal History With View Option",
            SizedBox(
              height: 200,
              child: LegalHistoryWidget(
                legalHistoryEntity: legalHistoryEntityTrue,
              ),
            ))
        ..addScenario(
            "Legal History Without View Option",
            SizedBox(
              height: 200,
              child: LegalHistoryWidget(
                legalHistoryEntity: legalHistoryEntityFalse,
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "legal_history_widget_golden");
    },
  );
}
