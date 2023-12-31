import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/linked_loan_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/linked_loan_details_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );
  AccountDetailsEntity getLinkedLoanDetails() {
    List<LinkedLoanEntity> linkedLoanEntity = [
      LinkedLoanEntity(
          amountOverdue: 0.0, businessLine: "", caseCount: 2, noOfAccounts: 3)
    ];

    AccountDetailsEntity entity =
        AccountDetailsEntity(linkedLoanEntity: linkedLoanEntity);
    return entity;
  }

  testGoldens(
    "Linked Loan Details",
    (tester) async {
      builder.addScenario(
        "Linked Loan Details",
        LinkedLoanDetailsWidget(
          accountDetailsEntity: getLinkedLoanDetails(),
        ),
      );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "linked_loan_details_golden_test");
    },
  );
}
