import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/linked_loan/presentation/ui/components/linked_loan_contact_bottom_sheet.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 0.5)},
  );

  String primaryContact = "1233456790";
  String altContact = "0913345670";

  List<ContactNumberEntity> getContactList({isContactNumberValid}) {
    List<ContactNumberEntity> contactNumberListEntity = [];
    contactNumberListEntity.add(ContactNumberEntity(
        phoneNumber: primaryContact,
        type: kPrimaryNumber,
        isInvalidContactNumber: isContactNumberValid,
        contactIndex: 1,
        isMainContact: true));
    contactNumberListEntity.add(ContactNumberEntity(
        phoneNumber: altContact,
        type: "Alternate contact no.",
        isInvalidContactNumber: isContactNumberValid,
        contactIndex: 1));
    return contactNumberListEntity;
  }

  testGoldens(
    "Linked_Loan_Contact_list_bottom_sheet",
    (tester) async {
      builder
        ..addScenario(
          "Linked loan Contact list bottom sheet with valid contact true",
          Expanded(
            child: LinkedLoanContactBottomSheet(
              contactNumberListEntity:
                  getContactList(isContactNumberValid: false),
            ),
          ),
        )
        ..addScenario(
          " Linked loan Contact list bottom sheet with valid contact false",
          Expanded(
            child: LinkedLoanContactBottomSheet(
              contactNumberListEntity:
                  getContactList(isContactNumberValid: true),
            ),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "linked_loan_contact_bottom_sheet_golden_test");
    },
  );
}
