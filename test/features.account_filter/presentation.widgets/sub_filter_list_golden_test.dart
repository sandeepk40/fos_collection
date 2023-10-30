import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/screens/filter_screen.dart';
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
    List<SubFilterCategory> items = [
      SubFilterCategory(name: "High", description: '')..isSelected=true,
      SubFilterCategory(name: "Medium", description: ''),
      SubFilterCategory(name: "Low", description: ''),
    ];

    List<MainFilterCategory>? listOfFilter = [
      MainFilterCategory(name: 'Collection Status', isSelected: true, viewType: 0, subCategories: items),
    ];
    return Container(
        width: 300,
        height: 343,
        child: SubFilterWidget(viewType,items));
  }

  testGoldens(
    "Filter Main Listing Card",
        (tester) async {
      builder
        ..addScenario(
          'Filter Main Listing Card selected',
          mainFilterCard(viewType:  SubFilterTypeEnum.radioSingleSelectView
          ),
        )
      ..addScenario(
        'Filter Main Listing Card selected',
        mainFilterCard(viewType:  SubFilterTypeEnum.checkBoxMultiSelectView
        ),
      );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "sub_filter_list_golden_test_npc");
    },
  );

}
