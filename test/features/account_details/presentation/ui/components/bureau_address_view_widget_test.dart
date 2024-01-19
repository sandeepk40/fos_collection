import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/bureau_address_view.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/bureau_address_widget.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  final List<ContactAddressEntity>? bureauAddressEntity = [
    ContactAddressEntity(
        type: "officeAddress",
        state: "",
        city: "",
        addressLine2: "",
        addressLine1: "",
        isAddressValid: true)
  ];
  testWidgets("Bureau Address View", (WidgetTester tester) async {
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: BureauAddressView(
      bureauAddressEntity: bureauAddressEntity,
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(BureauAddressWidget), findsOneWidget);
  });

  testWidgets("Bureau Address View on back pressed",
      (WidgetTester tester) async {
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: BureauAddressView(
      bureauAddressEntity: bureauAddressEntity,
    ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(BureauAddressWidget), findsOneWidget);
    await tester.tap(find.byIcon(FOSIcons.back_icon));
  });
}
