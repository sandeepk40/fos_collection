import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/customer_card_alert_list_item_alert_widget.dart";

void main() {
  testWidgets("CustomerCardAlertListItemWidget renders correctly", (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomerCardAlertListItemWidget(

          ),
        ),
      ),
    );

    expect(find.byType(CustomerCardAlertListItemWidget), findsOneWidget);
  });
}