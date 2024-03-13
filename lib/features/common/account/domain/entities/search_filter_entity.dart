import "package:equatable/equatable.dart";

import "filter_category_entity.dart";

class SearchFilterEntity extends Equatable {
  FilterCategoryEntity filterItem;
  FilterCategoryEntity sortItem;
  List<FilterCategoryEntity>? listFilterCategories;

  SearchFilterEntity(
      {required this.filterItem,
      required this.sortItem,
      this.listFilterCategories});
  @override
  List<Object?> get props => [
    filterItem,
    sortItem,
    listFilterCategories,
  ];
}
