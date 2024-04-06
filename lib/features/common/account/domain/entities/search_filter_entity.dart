import "package:equatable/equatable.dart";

import "filter_category_entity.dart";

class SearchFilterEntity extends Equatable {
  FilterCategoryEntity filterItem;
  FilterCategoryEntity sortItem;
  FilterCategoryEntity? filterByFeItem;
  List<FilterCategoryEntity>? listFilterCategories;

  SearchFilterEntity(
      {required this.filterItem,
      required this.sortItem,
      this.listFilterCategories,
      this.filterByFeItem});
  @override
  List<Object?> get props => [
    filterItem,
    sortItem,
    filterByFeItem,
    listFilterCategories,
  ];
}
