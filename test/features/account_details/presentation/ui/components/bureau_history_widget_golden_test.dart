import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/bureau_history_entity.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/bureau_history_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );
  AccountDetailsEntity getBureauHistoryDetails() {
    BureauHistoryEntity bureauHistoryEntity = BureauHistoryEntity(
      bureauAsOnDate: "",
      suitFiledAndWilfulDefaulter: true,
      offUsLastPaymentDate: "",
      offUsLastPaymentAmount: 0.0,
      offUsDefaultDPD: 0,
      offUsDefaultDate: "",
      bureauContactDetails: [
        ContactNumberEntity(phoneNumber: "888888889", type: "registered"),
        ContactNumberEntity(phoneNumber: "123456789", type: "office")
      ],
      bureauAddress: [
        ContactAddressEntity(
            type: "", state: "", addressLine2: "", addressLine1: "", city: ""),
      ],
      productType: "",
    );

    AccountDetailsEntity entity =
        AccountDetailsEntity(bureauHistoryEntity: bureauHistoryEntity);
    return entity;
  }

  testGoldens(
    "BureauHistory",
    (tester) async {
      builder.addScenario(
        "BureauHistory",
        BureauHistoryWidget(
          bureauHistoryEntity: getBureauHistoryDetails().bureauHistoryEntity,
        ),
      );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "bureau_history_golden_test");
    },
  );
}
