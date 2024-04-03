import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/fc_address_details_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  Widget buildAddressDetailsWidget(
      {required bool isValidAddress,
      required bool isSelected,
      required bool showOptionMenu}) {
    return SizedBox(
      width: 300.0,
      height: 100.0,
      child: FcAddressDetailsWidget(
        recordPtpMomAddressEntity: AddressEntity(
            primaryBorrowerAddressType: "Permanent address",
            addressLine1: "345-B, 2/7, Shanti Mahal Bldg.",
            addressLine2: "S.K Marg,Palghar, Maharashtra 401404"),
        itemIndex: 0,
      ),
    );
  }

  testGoldens(
    "Contact Details Widget Test",
    (tester) async {
      builder
        ..addScenario(
            "Address Details with valid address",
            buildAddressDetailsWidget(
                isValidAddress: true, isSelected: true, showOptionMenu: true))
        ..addScenario(
            "Address Details without valid address",
            buildAddressDetailsWidget(
                isValidAddress: false,
                isSelected: false,
                showOptionMenu: false));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "fc_address_details_widget_golden_test");
    },
  );
}
