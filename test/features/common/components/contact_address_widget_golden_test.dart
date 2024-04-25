import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/common/components/contact_address_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  List<AddressEntity> getAddressEntityList() {
    List<AddressEntity> listAddress = [];

    AddressEntity addressEntity;
    addressEntity = AddressEntity(
      primaryBorrowerAddressId: 1,
      primaryBorrowerAddressType: "home",
      addressLine1: "206-jainagar",
      addressLine2: "patna",
      addressLine3: '',
      city: "uttar pradesh",
      state: "azamgarh",
      isAddressValid: true,
    );
    listAddress.add(addressEntity);

    addressEntity = AddressEntity(
      primaryBorrowerAddressId: 1,
      primaryBorrowerAddressType: "Primary address",
      addressLine1: "206-patna",
      addressLine2: "raipur",
      addressLine3: 'jp nagar',
      city: "uttar pradesh",
      state: "azamgarh",
      isAddressValid: true,
    );
    listAddress.add(addressEntity);

    addressEntity = AddressEntity(
      primaryBorrowerAddressId: 1,
      primaryBorrowerAddressType: "Office address",
      addressLine1: "206-mangolia",
      addressLine2: "jp nagar",
      addressLine3: 'raj',
      city: "agara",
      state: "uttar pradesh",
      isAddressValid: true,
    );
    listAddress.add(addressEntity);

    return listAddress;
  }

  Widget buildAddressWidget({String? contactAddressText}) {
    return SizedBox(
      width: 300.0,
      height: 200.0,
      child: ContactAddressWidget(
        contactAddressText: contactAddressText,
        onTapAddAddress: () {

        },
        addressEntity: getAddressEntityList(),
        onSelectedContactAddress: (valus) {

        },
      ),
    );
  }

  testGoldens(
    "Contact Address ",
    (tester) async {
      builder
        ..addScenario(
          "with without contact Address Text",
          buildAddressWidget(),
        )
        ..addScenario(
          "with contact Address Text",
          buildAddressWidget(contactAddressText: "Primary address"),
        );

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(tester, "contact_address_widget_golden_test");
    },
  );
}
