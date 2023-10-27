import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/screens/filter_screen.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/filter_bottom_view.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/sub_filter_screen.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:dls/theme/app_theme.dart';

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  Widget mainFilterCard(
      {
        required SubFilterTypeEnum viewType
      }) {

    return FilterBottomView(clearAll: () {  },applyFilters: (){},strClearAll: "Clear All", strApply: "Apply",);
  }

  testGoldens(
    "Filter Main Listing Card",
        (tester) async {
      builder
          .addScenario(
        'Filter Main Listing Card selected',
        mainFilterCard(viewType:  SubFilterTypeEnum.radioSingleSelectView
        ),
      );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "filter_bottom_bar_golden_test_npc");
    },
  );

}
