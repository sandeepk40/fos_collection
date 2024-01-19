
import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/bureau_contact_number_view.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/bureau_contact_number_widget.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  final List<ContactNumberEntity>? bureauContactDetailsEntity = [
    ContactNumberEntity(
      type: "primaryNumber",
      isContactNumberValid: true,
      id: 1,
      phoneNumber: "123465675677"
    )
  ];
  testWidgets("Bureau Address View", (WidgetTester tester) async {
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
        childWidget: BureauContactNumberView(bureauContactDetailsEntity: bureauContactDetailsEntity,
        ));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(BureauContactNumberWidget), findsOneWidget);
  });

  testWidgets("Bureau Address View on back pressed",
          (WidgetTester tester) async {
            final TestableWidgetWrapper widget = TestableWidgetWrapper(
                childWidget: BureauContactNumberView(bureauContactDetailsEntity: bureauContactDetailsEntity,
                ));
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pumpAndSettle();
        expect(find.byType(BureauContactNumberWidget), findsOneWidget);
        await tester.tap(find.byIcon(FOSIcons.back_icon));
      });
}