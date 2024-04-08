import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import 'package:fos_collection/core/components/filter_chip/item_search_filter_widget.dart';
import "package:fos_collection/core/components/filter/domain/filter_category_entity.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 3, widthToHeightRatio: 1)},
  );

  Widget buildFilterWidget() {
    FilterCategoryEntity filterCategoryEntity = FilterCategoryEntity(
        categoryName: "Filter", filterCategoryType: FilterCategoryType.filter);
    return SizedBox(
      width: 100.0,
      height: 40.0,
      child: SearchFilterItem(filterCategory: filterCategoryEntity),
    );
  }

  Widget buildFilterWidgetNoSelection() {
    FilterCategoryEntity filterCategoryEntity = FilterCategoryEntity(
        categoryName: "Filter", filterCategoryType: FilterCategoryType.filter);
    return SizedBox(
      width: 100.0,
      height: 40.0,
      child: SearchFilterItem(filterCategory: filterCategoryEntity),
    );
  }

  Widget buildFilterCategoryWidget({int selectedFilterCount = 0}) {
    FilterCategoryEntity filterCategoryEntity =
        FilterCategoryEntity(categoryName: "New Allocation");
    return SizedBox(
      width: 150.0,
      height: 40.0,
      child: SearchFilterItem(
          filterCategory: filterCategoryEntity,
          selectedFilterCount: selectedFilterCount),
    );
  }

  Widget buildFilterCategoryWidgetWithType({int selectedFilterCount = 0}) {
    FilterCategoryEntity filterCategoryEntity = FilterCategoryEntity(
        categoryName: "New Allocation",
        filterCategoryType: FilterCategoryType.filter);
    return SizedBox(
      width: 200.0,
      height: 40.0,
      child: SearchFilterItem(
          filterCategory: filterCategoryEntity,
          selectedFilterCount: selectedFilterCount),
    );
  }

  Widget buildFilterCategoryWidgetWithCount() {
    FilterCategoryEntity filterCategoryEntity =
        FilterCategoryEntity(categoryName: "New Allocation");
    return SizedBox(
      width: 150.0,
      height: 40.0,
      child: SearchFilterItem(filterCategory: filterCategoryEntity),
    );
  }

  Widget buildSortWidget() {
    FilterCategoryEntity filterCategoryEntity = FilterCategoryEntity(
        categoryName: "Sort", filterCategoryType: FilterCategoryType.sort);
    return SizedBox(
      width: 100.0,
      height: 40.0,
      child: SearchFilterItem(filterCategory: filterCategoryEntity),
    );
  }

  testGoldens(
    "Filters Widget Test",
    (tester) async {
      builder
        ..addScenario(
          "Filter Widget With Selection",
          buildFilterWidget(),
        )
        ..addScenario(
          "Filter Widget Without Selection",
          buildFilterWidgetNoSelection(),
        )
        ..addScenario(
          "Sort Widget",
          buildSortWidget(),
        )
        ..addScenario(
          "Sort Widget",
          buildFilterCategoryWidgetWithCount(),
        )
        ..addScenario(
          "Filter Selected Category Widget",
          buildFilterCategoryWidget(selectedFilterCount: 2),
        )
        ..addScenario(
          "Filter Selected Category Widget With Type",
          buildFilterCategoryWidgetWithType(selectedFilterCount: 2),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(
          tester, "item_search_filter_widget_golden_test");
    },
  );
}
