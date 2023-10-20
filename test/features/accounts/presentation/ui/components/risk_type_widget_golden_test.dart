import 'package:dls/theme/app_theme.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/features/accounts/presentation/ui/components/risk_type_widget.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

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
          "Very Low Risk Type",
          RiskTypeWidget(
              color: kVeryLowRiskColor,
              title: 'Very Low Risk',
              isCCReffered: true),
        )
        ..addScenario(
          "Low Risk Type",
          RiskTypeWidget(color: kLowRiskColor, title: 'Low Risk'),
        )
        ..addScenario(
          "Medium Risk Type",
          RiskTypeWidget(
              color: kMediumRiskColor,
              title: 'Medium Risk',
              isCCReffered: true),
        )
        ..addScenario(
          "High Risk Type",
          RiskTypeWidget(color: kHighRiskColor, title: 'High Risk'),
        )
        ..addScenario(
          "Very High Risk Type",
          RiskTypeWidget(color: kVeryHighRiskColor, title: 'Very High Risk'),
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
