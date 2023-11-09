import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/account_details/domain/entities/borrower_details_entity.dart";
import "package:fos_collection/features/ptp_mom/presentation/ui/components/fc_address_details_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  Widget buildAddressDetailsWidget(
      bool isValidAddress, bool isSelected, bool showOptionMenu) {
    AddressEntity recordPtpMomAddressEntity = AddressEntity();
    recordPtpMomAddressEntity.type = "Permanent address";
    recordPtpMomAddressEntity.addressLine1 = "345-B, 2/7, Shanti Mahal Bldg.";
    recordPtpMomAddressEntity.addressLine2 =
        "S.K Marg,Palghar, Maharashtra 401404";
    recordPtpMomAddressEntity.isSelected = isSelected;
    recordPtpMomAddressEntity.showOptionMenu = showOptionMenu;
    recordPtpMomAddressEntity.isAddressValid = isValidAddress;
    return SizedBox(
      width: 300.0,
      height: 100.0,
      child: FcAddressDetailsWidget(
        recordPtpMomAddressEntity: recordPtpMomAddressEntity,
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
          buildAddressDetailsWidget(true, true, true),
        )
        ..addScenario(
          "Address Details without valid address",
          buildAddressDetailsWidget(false, false, false),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(
          tester, "fc_address_details_widget_golden_test");
    },
  );
}
