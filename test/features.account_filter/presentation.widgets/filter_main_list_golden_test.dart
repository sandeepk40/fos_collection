import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/filter_main_list_tile.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/presentation/ui/components/allocated_account_card.dart';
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
      SubFilterCategory(name: "High", description: ''),
      SubFilterCategory(name: "Medium", description: ''),
      SubFilterCategory(name: "Low", description: ''),
    ];

    List<MainFilterCategory>? listOfFilter = [
      MainFilterCategory(name: 'Collection Status', isSelected: true, viewType: 0, subCategories: items),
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
