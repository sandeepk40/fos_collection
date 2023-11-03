import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/filter_main_list_tile.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:dls/theme/app_theme.dart';

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  Widget mainFilterCard(
      {bool isSelected = false,
      }) {
    List<SubFilterCategory> items = [
      SubFilterCategory(name: "High"),
      SubFilterCategory(name: "Medium"),
      SubFilterCategory(name: "Low"),
    ];

    List<MainFilterCategory>? listOfFilter = [
      MainFilterCategory(name: 'Collection Status',type:'CollectionStatus',subCategories: items,  viewType: 0, order: 0, isSelected: true)
    ];
    return FilterMainTileItem(isSelected: isSelected,onSelect: (){},filterItem: listOfFilter.first,);
  }

  testGoldens(
    "Filter Main Listing Card",
    (tester) async {
      builder
        ..addScenario(
          'Filter Main Listing Card selected',
          mainFilterCard(
              isSelected: true,
             ),
        )
        ..addScenario(
          'Filter Main Listing Card not selected',
            mainFilterCard(
              isSelected: false,
            ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(tester, "filter_main_list_golden_test_npc");
    },
  );

}
