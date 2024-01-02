import "package:dls/theme/app_theme.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_colors.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/risk_type_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 3, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Different Risk Types",
    (tester) async {
      builder
        ..addScenario(
          "CC Referred",
          const RiskTypeWidget(
            color: kVeryHighRiskColor,
            title: "Very High Risk",
            isCCReferred: true,
          ),
        )
        ..addScenario(
          "Very Low Risk Type",
          const RiskTypeWidget(
              color: kVeryLowRiskColor,
              title: "Very Low Risk",
              isCCReferred: true,
              riskTypeEnum: RiskType.veryLowRisk),
        )
        ..addScenario(
          "Low Risk Type",
          const RiskTypeWidget(
              color: kLowRiskColor,
              title: "Low Risk",
              riskTypeEnum: RiskType.lowRisk),
        )
        ..addScenario(
          "Medium Risk Type",
          const RiskTypeWidget(
              color: kMediumRiskColor,
              title: "Medium Risk",
              isCCReferred: true,
              riskTypeEnum: RiskType.mediumRisk),
        )
        ..addScenario(
          "High Risk Type",
          const RiskTypeWidget(
              color: kHighRiskColor,
              title: "High Risk",
              riskTypeEnum: RiskType.highRisk),
        )
        ..addScenario(
          "Very High Risk Type",
          const RiskTypeWidget(
              color: kVeryHighRiskColor,
              title: "Very High Risk",
              riskTypeEnum: RiskType.veryHighRisk),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "risk_type_widget_golden_test");
    },
  );
}
