import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/account_details/domain/entities/contact_number_entity.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/bureau_contact_number_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );
  List<ContactNumberEntity> getContactDetails() {
    List<ContactNumberEntity> addressEntity = [
      ContactNumberEntity(phoneNumber: "040-23414200", type: "Office Number"),
      ContactNumberEntity(phoneNumber: "123456789", type: "Mobile"),
    ];

    return addressEntity;
  }

  testGoldens(
    "Bureau Contact Details",
    (tester) async {
      builder.addScenario(
        "Bureau Contact Details",
        BureauContactNumberWidget(
          contactNumberEntity: getContactDetails(),
        ),
      );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "bureau_contact_details_golden_test");
    },
  );
}
