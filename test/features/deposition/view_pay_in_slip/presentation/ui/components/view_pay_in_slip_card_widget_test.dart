import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/domain/entities/view_pay_in_slip_entity.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/presentation/ui/components/view_pay_in_slip_card_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../../common/testable_widget_wrapper.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  ViewPayInSlipCardWidget getViewPayInSlipCardWidget(
    ViewPayInSlipType type,
    List<PayInSlipBankDetailEntity> payInSlipBankDetailsEntity, {
    String placeOfDeposit = "",
    String branch = "",
    String reason = "",
  }) {
    return ViewPayInSlipCardWidget(
      viewPayInSlipEntity: ViewPayInSlipEntity(
        payInSlipNo: "75628889423937490",
        status: type.text,
        statusType: type,
        statusColor: type.color,
        totalAmount: 50000,
        pisCreationDate: "24 May 2023",
        pisUpdatedDate: "28 May 2023",
        placeOfDeposit: placeOfDeposit,
        listPayInSlipBankDetailEntity: payInSlipBankDetailsEntity,
        reason: reason,
      ),
    );
  }

  testGoldens(
    "View Pay In Slip Card",
    (tester) async {
      builder
        ..addScenario(
          "View Pay In Slip In Crated Status",
          getViewPayInSlipCardWidget(
            ViewPayInSlipType.created,
            [],
          ),
        )
        ..addScenario(
          "View Pay In Slip In Rejected Status",
          getViewPayInSlipCardWidget(
            ViewPayInSlipType.rejected,
            placeOfDeposit: "Bank",
            [
              PayInSlipBankDetailEntity(
                branchName: "HDFC - CA - 002323223",
                branchCode: "SAD",
                tcCode: "12123",
              ),
            ],
            reason:
                "Reason: Pay-in slip & bank acknowledgement slip amount mismatch",
          ),
        )
        ..addScenario(
          "View Pay In Slip In Pending Status",
          getViewPayInSlipCardWidget(
            ViewPayInSlipType.pending,
            placeOfDeposit: "MFFSL",
            [
              PayInSlipBankDetailEntity(
                branchName: "THANE",
                branchCode: "SAD",
              ),
            ],
            branch: "",
          ),
        )
        ..addScenario(
          "View Pay In Slip In Completed Status",
          getViewPayInSlipCardWidget(
            ViewPayInSlipType.completed,
            placeOfDeposit: "Bank",
            [
              PayInSlipBankDetailEntity(
                branchName: "HDFC - CA - 002323223",
                branchCode: "SAD",
                tcCode: "12123",
              ),
            ],
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "view_pay_in_slip_card_widget");
    },
  );
}
