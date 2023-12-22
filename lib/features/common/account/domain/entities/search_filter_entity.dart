import "filter_category_entity.dart";

class SearchFilterEntity {
  FilterCategoryEntity filterItem;
  FilterCategoryEntity sortItem;
  List<FilterCategoryEntity>? listFilterCategories;

  SearchFilterEntity(
      {required this.filterItem,
      required this.sortItem,
      this.listFilterCategories});
}
