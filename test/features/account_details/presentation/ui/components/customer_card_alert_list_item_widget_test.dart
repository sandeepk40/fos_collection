import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_alert_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/customer_card_alert_list_item_alert_widget.dart";
import "package:fos_collection/l10n/allocated_accounts_localizations.dart";

void main() {
  testWidgets("CustomerCardAlertListItemWidget renders correctly",
      (WidgetTester tester) async {
        // Mock data for alertEntity
        final alertEntity = AccountDetailsAlertEntity(
          alertType: AlertType.settlement,  // You can choose any AlertType here
          amount: 1000.0,
          date: "2023-02-01",
        );
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: [AllocatedAccountLocalizations.delegate],
        supportedLocales: [const Locale('en', 'US')],
        home: Scaffold(
          body: CustomerCardAlertListItemWidget(
            alertEntity: alertEntity,
            isEnable: true,
            prefixIcon: FOSIcons.error_icon,
            suffixIcon: FOSIcons.arrow_icon,  // Mock suffix icon
            fontStyle: TextStyle(fontSize: 16),
            width: 300,
            showInfoWindow: false,
          ),
        ),
      ),
    );

    expect(find.byType(CustomerCardAlertListItemWidget), findsOneWidget);
        expect(find.byIcon(FOSIcons.error_icon), findsOneWidget);  // Ensure prefix icon is rendered
        expect(find.byIcon(FOSIcons.arrow_icon), findsOneWidget);
      });

  // Test Suffix Icon Visibility (for rcUpdateStatus)
  testWidgets('suffix icon visibility for rcUpdateStatus alert', (WidgetTester tester) async {
    var alertEntity = AccountDetailsAlertEntity(alertType: AlertType.rcUpdateStatus);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: [AllocatedAccountLocalizations.delegate],
        supportedLocales: [const Locale('en', 'US')],
        home: Scaffold(
          body: CustomerCardAlertListItemWidget(
            alertEntity: alertEntity,
          ),
        ),
      ),
    );

    // Check if suffix icon is not rendered
    expect(find.byIcon(FOSIcons.close), findsNothing);
  });
}
