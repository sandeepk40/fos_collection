import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/theme/app_theme.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_alert_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/customer_card_alert_list_item_alert_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Customer Card Alert List Item Widget Golden Test",
        (tester) async {

      builder.addScenario(
        "Customer Card Alert List Item For Info",
        Container(
          width: 300,
          height: 50,
          child: CustomerCardAlertListItemWidget(
              prefixIcon: FOSIcons.info_blue,
             // alertEntity: AccountDetailsAlertEntity(status: true,date: "23 May 2024",alertType: AlertType.preApprovedSettlement)
          ),
        ),
      );

      builder.addScenario(
        "Customer Card Alert List Item For Actions",
        Container(
          width: 300,
          height: 50,
          child: CustomerCardAlertListItemWidget(
              suffixIcon: FOSIcons.arrow_icon,
              //alertEntity: AccountDetailsAlertEntity(status: true, alertType: AlertType.linkedLoans, hpaNumber: "000005377", clusterId: "45789")
          ),
        ),
      );


      builder.addScenario(
        "Customer Card Alert List Item For Actions with Warn Icon",
        Container(
          width: 300,
          height: 50,
          child: CustomerCardAlertListItemWidget(
              prefixIcon: FOSIcons.error_icon,
              suffixIcon: FOSIcons.arrow_icon,
             // alertEntity: AccountDetailsAlertEntity(status: true, amount: 1000,alertType: AlertType.linkedLoans, hpaNumber: "000005377", clusterId: "45789")
          ),
        ),
      );


      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));

      await screenMatchesGolden(tester, "customer_card_alert_list_item_golden_test");
    },
  );

}