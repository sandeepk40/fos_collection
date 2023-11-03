import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/screens/filter_screen.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/main_filter_view.dart';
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
    List<SubCategoryEntity> items = [
      SubCategoryEntity(name: "High")..isSelected=true,
      SubCategoryEntity(name: "Medium"),
      SubCategoryEntity(name: "Low"),
    ];

    List<CategoryEntity>? listOfFilter = [
      CategoryEntity(name: 'Collection Status',type:'CollectionStatus',subCategories: items,  viewType: 0, order: 0, isSelected: true),
    ];
    return Container(
        width: 300,
        height: 343,
        child: MainFilterView(listOfFilter,(value){},(value){}));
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
      await screenMatchesGolden(tester, "main_filter_view_golden_test_npc");
    },
  );

}
