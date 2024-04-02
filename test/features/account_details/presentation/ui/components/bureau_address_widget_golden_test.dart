import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/bureau_address_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );
  List<ContactAddressEntity> getAddressDetails() {
    List<ContactAddressEntity> addressEntity = [
      ContactAddressEntity(
          addressLine1: "33, Chakan MIDC",
          addressLine2: "Pimpri-chinchwad",
          state: "Maharashtra",
          city: "Pune"),
      ContactAddressEntity(
          addressLine1: "Hinjewadi Phase 1",
          addressLine2: "Hinjewadi",
          state: "Maharashtra",
          city: "Pune"),
    ];

    return addressEntity;
  }

  testGoldens(
    "Bureau Address Details",
    (tester) async {
      builder.addScenario(
        "Bureau Address Details",
        BureauAddressWidget(
          addressEntity: getAddressDetails(),
        ),
      );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "bureau_address_details_golden_test");
    },
  );
}
