import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_filter/domain/entities/category_entity.dart";
import "package:fos_collection/features/accounts/allocated_accounts/presentation/ui/components/chip_filter_widget.dart";
import "package:fos_collection/features/common/account/domain/entities/filter_category_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/search_filter_entity.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  List<CategoryEntity> selectedFilterClosure(List<CategoryEntity> value) {
    return value;
  }

  void updateCounter(int count) {}
  var subCategoryList = [
    "New Allocations",
    "Open PTP",
    "Broken PTP",
    "Follow Up",
    "NPA by Definition (NBD)",
    "Fully Paid",
    "Partially Paid",
    "Unpaid for this month",
    "Last 2 months no movement",
    "Last 3 months no movement",
    "Supervisor Visit Needed"
  ];
  Widget buildFilterWidget() {
    List<CategoryEntity>? filterCategory = [];
    List<SubCategoryEntity>? filterSubCategory = [];
    for (var item in subCategoryList) {
      SubCategoryEntity sce = SubCategoryEntity(name: item);
      var boolList = [true, false];
      filterSubCategory.add(sce);
    }
    filterSubCategory[0].isApplied = true;
    filterSubCategory[2].isApplied = true;

    CategoryEntity ce = CategoryEntity(
        name: "Collection Status",
        type: "CollectionStatus",
        subCategories: filterSubCategory,
        viewType: 0,
        order: 0);

    FilterCategoryEntity filterItem = FilterCategoryEntity(categoryName: "Filters");
    FilterCategoryEntity sortItem  = FilterCategoryEntity(categoryName: "Sort");
    List<FilterCategoryEntity>? listFilterCategories = [filterItem];

    SearchFilterEntity sfe = SearchFilterEntity(filterItem: filterItem, sortItem: sortItem,listFilterCategories: listFilterCategories);
    filterCategory.add(ce);
    return SizedBox(
      width: 700.0,
      height: 40.0,
      child: ChipFilterWidget(
          filterCategory, filterSubCategory, 0, sfe,  (value){}, (value){}, (){}),
    );
  }

  testGoldens(
    "Chip Filter Widget",
    (tester) async {
      builder
        ..addScenario(
          "Filter Chip Widget",
          buildFilterWidget(),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "chip_filter_widget_golden_test");
    },
  );
}
