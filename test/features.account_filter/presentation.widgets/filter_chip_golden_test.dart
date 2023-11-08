import "package:flutter/cupertino.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/account_filter/domain/entities/category_entity.dart";
import "package:fos_collection/features/account_filter/presentation/ui/screens/filter_screen.dart";
import "package:fos_collection/features/account_filter/presentation/ui/widgets/filter_chip.dart";
import "package:fos_collection/features/account_filter/presentation/ui/widgets/sub_filter_screen.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "package:dls/theme/app_theme.dart";

void main() {
  var builder;

  setUp(
        () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  Widget mainFilterChipCard() {

    List<SubCategoryEntity> items = [
      SubCategoryEntity(name: "New Allocations")..isSelected=true,
      SubCategoryEntity(name: "Open PTP"),
      SubCategoryEntity(name: "Broken PTP")..isSelected =true,
      SubCategoryEntity(name: "NPA by Definition (NBD)")..isSelected=true,
      SubCategoryEntity(name: "Last 2 months no movement"),
      SubCategoryEntity(name: "Supervisor Visit Needed"),
    ];

    List<CategoryEntity>? listOfFilter = [
      CategoryEntity(name: "Collection Status",type:"CollectionStatus",subCategories: items,  viewType: 0, order: 0, isSelected: true),
    ];
    return Container(
        width: 300,
        height: 343,
        child: FilterChipWidget(listOfFilter,);
  }

  testGoldens(
    "Filter Main Listing Card",
        (tester) async {
      builder
        ..addScenario(
          "Filter Main Listing Card selected",
          mainFilterCard(viewType:  SubFilterTypeEnum.radioSingleSelectView
          ),
        )
        ..addScenario(
          "Filter Main Listing Card selected",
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