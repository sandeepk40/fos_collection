
import 'package:dls/theme/app_theme.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 3, widthToHeightRatio: 1)},
  );


  testGoldens(
    'Customer Details',
        (tester) async {

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, 'customer_details_golden_test');
    },
  );
}
