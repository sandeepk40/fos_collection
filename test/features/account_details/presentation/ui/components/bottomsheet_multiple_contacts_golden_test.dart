import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
<<<<<<< HEAD
import "package:fos_collection/features/account_details/domain/entities/address_entity.dart";
=======
import "package:fos_collection/core/collection_enums.dart";
>>>>>>> 085e7610790029fa35a4206a8a652d54535d439e
import "package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/borrower_contact_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

    var entity = BorrowerDetailsEntity(
          isIndividual: true,
          firstName: "",
          middleName: "",
          lastName: "",
          fatherName: "",
          mobileNumber: "9999999999",
          altMobileNumber: "8888888888",
          currentAddress:
          AddressEntity(addressLine1: "", addressLine2: "", city: "", state: ""),
          permanentAddress:
          AddressEntity(addressLine1: "", addressLine2: "", city: "", state: ""),
          officeAddress:
          AddressEntity(addressLine1: "", addressLine2: "", city: "", state: ""),
          segment: "",
          segmentSubType: "");


  testGoldens(
    "Bottom Sheet for Multiple contacts",
        (tester) async {
      builder
        ..addScenario(
          "Bottom Sheet for Multiple contacts",
          Container(
            width: 450,
            height: 500,
            child: BorrowerContactWidget(
                entity,
                ContactActionItemType.call),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "bottomsheet_multiple_contacts_golden");
    },
  );
}
