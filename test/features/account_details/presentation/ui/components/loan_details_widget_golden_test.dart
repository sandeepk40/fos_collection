import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/loan_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/loan_details_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 0.5)},
  );
  LoanDetailsEntity? getLoanDetails() {
    AccountDetailsEntity entity =
        AccountDetailsEntity(loanDetailsEntity: LoanDetailsEntity());
    return entity.loanDetailsEntity;
  }

  testGoldens(
    "Loan Details",
    (tester) async {
      builder
        ..addScenario(
          "Loan Details with data",
          SizedBox(
            height: 450,
            child: LoanDetailsWidget(
              loanDetailsEntity: getLoanDetails(),
            ),
          ),
        )
        ..addScenario(
          "Loan Details without data",
          SizedBox(
            height: 450,
            child: LoanDetailsWidget(
              loanDetailsEntity: getLoanDetails(),
            ),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "loan_details_golden_test");
    },
  );
}
