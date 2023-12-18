import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/contact_list_bottom_sheet.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 3, widthToHeightRatio: 0.5)},
  );

  String primaryContact = "1233456790";
  String altContact = "0913345670";

  List<ContactNumberEntity> getContactList({isContactNumberValid}) {
    List<ContactNumberEntity> contactNumberListEntity = [];
    contactNumberListEntity.add(ContactNumberEntity(
        phoneNumber: primaryContact,
        type: kPrimaryNumber,
        isContactNumberValid: isContactNumberValid));
    contactNumberListEntity.add(ContactNumberEntity(
        phoneNumber: altContact,
        type: kAlternateContact,
        isContactNumberValid: isContactNumberValid));
    return contactNumberListEntity;
  }

  testGoldens(
    "Contact_list_bottom_sheet Widget",
    (tester) async {
      builder
        ..addScenario(
          "Contact list bottom sheet with valid contact true",
          SizedBox(
            width: 700.0,
            height: 700,
            child: ContactListBottomSheet(
              contactNumberListEntity:
                  getContactList(isContactNumberValid: false),
            ),
          ),
        )
        ..addScenario(
          "Contact list bottom sheet with valid contact false",
          SizedBox(
            width: 700.0,
            height: 700,
            child: ContactListBottomSheet(
              contactNumberListEntity:
                  getContactList(isContactNumberValid: true),
            ),
          ),
        )
        ..addScenario(
        "Contact list bottom sheet with valid contact true"
            " and primary contact selected",
        SizedBox(
          width: 700.0,
          height: 700,
          child: ContactListBottomSheet(
            contactNumberListEntity:
            getContactList(isContactNumberValid: false),
            selectedContactNumber: primaryContact,
          ),
        ),
      );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "contact_list_bottom_sheet_golden_test");
    },
  );
}
