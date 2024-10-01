import "package:flutter/cupertino.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/address_list_bottom_sheet.dart";
import "package:golden_toolkit/golden_toolkit.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {
      builder = GoldenBuilder.grid(
        columns: 3,
        widthToHeightRatio: 0.5,
      )
    },
  );

  testGoldens(
    "Address List BottomSheet",
    (tester) async {
      builder
        ..addScenario(
            "Address List",
            SizedBox(
              height: 400,
              child: AddressListBottomSheet(
                contactAddressListEntity: [
                  ContactAddressEntity(
                      type: "PERMANENT",
                      addressLine1: "33, Chakan MIDC",
                      addressLine2: "Pimpri-chinchwad",
                      state: "Maharashtra",
                      city: "Pune"),
                  ContactAddressEntity(
                      type: "OFFICE",
                      addressLine1: "Hinjewadi Phase 1",
                      addressLine2: "Hinjewadi",
                      state: "Maharashtra",
                      city: "Pune"),
                ],
                isEnable: true,
              ),
            ))
        // ..addScenario(
        //   "Wrong contact address.",
        //   SizedBox(
        //     height: 400,
        //     child: AddressListBottomSheet(
        //       contactAddressListEntity: [
        //         ContactAddressEntity(
        //             type: "PERMANENT",
        //             addressLine1: "33, Chakan MIDC",
        //             addressLine2: "Pimpri-chinchwad",
        //             state: "Maharashtra",
        //             city: "Pune",isAddressValid: false),
        //         ContactAddressEntity(
        //             type: "OFFICE",
        //             addressLine1: "Hinjewadi Phase 1",
        //             addressLine2: "Hinjewadi",
        //             state: "Maharashtra",
        //             city: "Pune"),
        //       ],
        //       isEnable: true,
        //     ),
        //   ))
        ..addScenario(
            "Offline",
            SizedBox(
              height: 400,
              child: AddressListBottomSheet(
                contactAddressListEntity: [
                  ContactAddressEntity(
                      type: "PERMANENT",
                      addressLine1: "33, Chakan MIDC",
                      addressLine2: "Pimpri-chinchwad",
                      state: "Maharashtra",
                      city: "Pune"),
                  ContactAddressEntity(
                      type: "OFFICE",
                      addressLine1: "Hinjewadi Phase 1",
                      addressLine2: "Hinjewadi",
                      state: "Maharashtra",
                      city: "Pune"),
                ],
                isEnable: false,
              ),
            ))
        ..addScenario(
            "No Data",
            SizedBox(
              height: 400,
              width: 250,
              child: AddressListBottomSheet(
                contactAddressListEntity: [],
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "address_list_bottom_sheet_golden_test");
    },
  );

  testGoldens(
    "Address List BottomSheet With Single Address",
    (tester) async {
      builder
        ..addScenario(
            "Address List With With Single Address",
            SizedBox(
              height: 400,
              child: AddressListBottomSheet(
                contactAddressListEntity: [
                  ContactAddressEntity(
                      type: "PERMANENT",
                      addressLine1: "33, Chakan MIDC",
                      addressLine2: "Pimpri-chinchwad",
                      state: "Maharashtra",
                      city: "Pune")
                ],
                isEnable: true,
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: collectionMaterialWidgetWrapper());
      await screenMatchesGolden(
          tester, "address_list_bottom_sheet_with_single_address_golden_test");
    },
  );
}
