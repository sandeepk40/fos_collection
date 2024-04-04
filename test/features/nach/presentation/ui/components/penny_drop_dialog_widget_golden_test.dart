import "package:dls/assets/app_asset.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/nach/presentation/ui/components/nach_status_dialog_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder1;
  late GoldenBuilder builder2;
  setUp(
    () {
      builder1 = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 0.6);
      builder2 = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 0.6);
    },
  );

  testGoldens(
    "PennyDrop Dialog Widget",
    (tester) async {
      builder1
        ..addScenario(
            "PennyDrop successful",
            Expanded(
              child: NACHStatusDialogWidget(
                image: AppAsset.document_success,
                title: "Penny drop successful!",
                beneficiaryName: "Balram Naidu Shadija",
                accountStatus: "Active",
                secondaryButtonTitle: "Proceed",
                onSecondaryButtonClick: () {},
                isCloseButtonVisible: true,
                onCloseButtonClick: () {},
              ),
            ))
        ..addScenario(
            "Inactive account",
            Expanded(
              child: NACHStatusDialogWidget(
                image: AppAsset.document_failed,
                title: "Inactive account",
                additionalText: "Provide other bank account details.",
                primaryButtonTitle: "Change account",
                onPrimaryButtonClick: () {},
                isCloseButtonVisible: true,
                onCloseButtonClick: () {},
              ),
            ));
      await tester.pumpWidgetBuilder(builder1.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "penny_drop_dialog_success_inactive_golden");
    },
  );
  testGoldens(
    "PennyDrop Dialog Widget",
    (tester) async {
      builder2
        ..addScenario(
            "Name mismatch with checkbox",
            Expanded(
              child: NACHStatusDialogWidget(
                image: AppAsset.document_failed,
                title: "Name Mismatch found",
                beneficiaryName: "Balram Naidu Shadija",
                accountStatus: "Active",
                declarationText:
                    "I hereby declare that I have verified the above mentioned Bank account details belong to the applicant",
                secondaryButtonTitle: "Proceed",
                onSecondaryButtonClick: () {},
                primaryButtonTitle: "Change account",
                onPrimaryButtonClick: () {},
                isCloseButtonVisible: true,
                onCloseButtonClick: () {},
              ),
            ))
        ..addScenario(
            "Name mismatch",
            Expanded(
              child: NACHStatusDialogWidget(
                image: AppAsset.document_failed,
                title: "Name Mismatch found",
                additionalText: "Provide other bank account details.",
                primaryButtonTitle: "Change account",
                onPrimaryButtonClick: () {},
                isCloseButtonVisible: true,
                onCloseButtonClick: () {},
              ),
            ));
      await tester.pumpWidgetBuilder(builder2.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "penny_drop_dialog_name_mismatch_golden");
    },
  );
}
