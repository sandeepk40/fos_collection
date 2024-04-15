import "package:equatable/equatable.dart";

import "filter_category_entity.dart";

class SearchFilterEntity extends Equatable {
  FilterCategoryEntity filterItem;
  FilterCategoryEntity? sortItem;
  FilterCategoryEntity? filterByFeItem;

  SearchFilterEntity(
      {required this.filterItem, this.sortItem, this.filterByFeItem});
  @override
  List<Object?> get props => [
        filterItem,
        sortItem,
        filterByFeItem,
      ];
}
