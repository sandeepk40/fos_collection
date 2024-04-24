import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/common/components/contact_address_list_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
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

    return listAddress;
  }

  Widget buildAddressListWidget({List<AddressEntity>? listAddressEntity}) {
    return ContactAddressListWidget(
      listAddressEntity: listAddressEntity,
      onTapAddressItem: (selectedIndex) {},
      onTapAddAddress: () {},
    );
  }

  testGoldens(
    "with Outlined Contact Address List ",
    (tester) async {
      builder
        ..addScenario(
            "With Address List Widget",
            SizedBox(
                width: 300.0,
                height: 300.0,
                child: buildAddressListWidget(
                    listAddressEntity: getAddressEntityList())))
        ..addScenario(
          "With Empty Address List Widget",
          SizedBox(
            width: 300.0,
            height: 200.0,
            child: buildAddressListWidget(),
          ),
        );

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "contact_address_list_widget_golden_test");
    },
  );
}
