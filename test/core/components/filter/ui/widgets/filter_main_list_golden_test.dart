import "package:flutter/cupertino.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/filter/domain/category_entity.dart";
import "package:fos_collection/core/components/filter/presentation/widgets/filter_main_tile_item.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "package:dls/theme/app_theme.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );

  Widget mainFilterCard({
    bool isSelected = false,
  }) {
    List<SubCategoryEntity> items = [
      SubCategoryEntity(name: "High"),
      SubCategoryEntity(name: "Medium"),
      SubCategoryEntity(name: "Low"),
    ];

    List<CategoryEntity>? listOfFilter = [
      CategoryEntity(
          name: "Collection Status",
          type: "CollectionStatus",
          subCategories: items,
          viewType: 0,
          order: 0,
          isSelected: true)
    ];
    return FilterMainTileItem(
      isSelected: isSelected,
      onSelect: () {},
      filterItem: listOfFilter.first,
    );
  }

  testGoldens(
    "Filter Main Listing Card",
    (tester) async {
      builder
        ..addScenario(
          "Filter Main Listing Card selected",
          mainFilterCard(
            isSelected: true,
          ),
        )
        ..addScenario(
          "Filter Main Listing Card not selected",
          mainFilterCard(),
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
