import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/account_filter/domain/entities/category_entity.dart";
import "package:fos_collection/features/account_filter/presentation/ui/widgets/filter_chip.dart";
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
      sce.isSelected = (boolList..shuffle()).first;
      filterSubCategory.add(sce);
    }
    CategoryEntity ce = CategoryEntity(
        name: "Collection Status",
        type: "CollectionStatus",
        subCategories: filterSubCategory,
        viewType: 0,
        order: 0);
    filterCategory.add(ce);
    return SizedBox(
      width: 700.0,
      height: 80.0,
      child: FilterChipWidget(
          filterCategory, updateCounter, selectedFilterClosure),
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
