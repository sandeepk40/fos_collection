import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/loan_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/repayment_schedule_details_widget.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/repayment_schedule_view.dart";

import "../../../../common/testable_widget_wrapper.dart";

void main() {
  LoanDetailsEntity loanDetailsEntity = LoanDetailsEntity();
  testWidgets("Repayment Schedule Screen", (WidgetTester tester) async {
    final TestableWidgetWrapper widget =
        TestableWidgetWrapper(childWidget: RepaymentScheduleView(loanDetailsEntity: loanDetailsEntity,));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(RepaymentScheduleDetailsWidget), findsOneWidget);
  });

  testWidgets("Repayment Schedule Screen on back pressed", (WidgetTester tester) async {
    final TestableWidgetWrapper widget =
    TestableWidgetWrapper(childWidget: RepaymentScheduleView(loanDetailsEntity: loanDetailsEntity,));
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.byType(RepaymentScheduleDetailsWidget), findsOneWidget);
    await tester.tap(find.byIcon(FOSIcons.back_icon));
  });
}
