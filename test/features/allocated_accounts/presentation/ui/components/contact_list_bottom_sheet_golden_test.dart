import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/contact_list_bottom_sheet.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 0.7)},
  );

  String primaryContact = "1233456790";
  String altContact = "0913345670";

  List<ContactNumberEntity> getContactList({isContactNumberValid}) {
    List<ContactNumberEntity> contactNumberListEntity = [];
    contactNumberListEntity.add(ContactNumberEntity(
        phoneNumber: primaryContact,
        type: kPrimaryNumber,
        isInvalidContactNumber: isContactNumberValid));
    contactNumberListEntity.add(ContactNumberEntity(
        phoneNumber: altContact,
        type: "Alternate contact no.",
        isInvalidContactNumber: isContactNumberValid));
    return contactNumberListEntity;
  }

  testGoldens(
    "Contact_list_bottom_sheet Widget",
    (tester) async {
      builder
        ..addScenario(
          "Contact list bottom sheet with valid contact true",
          Expanded(
            child: ContactListBottomSheet(
              contactNumberListEntity:
                  getContactList(isContactNumberValid: false),
            ),
          ),
        )
        ..addScenario(
          "Contact list bottom sheet with valid contact false",
          Expanded(
            child: ContactListBottomSheet(
              contactNumberListEntity:
                  getContactList(isContactNumberValid: true),
            ),
          ),
        )
        ..addScenario(
          "Contact list bottom sheet with valid contact true"
          " and primary contact selected",
          Expanded(
            child: ContactListBottomSheet(
              contactNumberListEntity:
                  getContactList(isContactNumberValid: false),
              selectedContactNumber: primaryContact,
            ),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "contact_list_bottom_sheet_golden_test");
    },
  );
}
