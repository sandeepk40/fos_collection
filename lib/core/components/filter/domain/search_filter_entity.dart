import "package:equatable/equatable.dart";

import '../../../../../core/components/filter/domain/filter_category_entity.dart';

class SearchFilterEntity extends Equatable {
  FilterCategoryEntity filterItem;
  FilterCategoryEntity? sortItem;

  SearchFilterEntity({
    required this.filterItem,
    this.sortItem,
  });
  @override
  List<Object?> get props => [
        filterItem,
        sortItem,
      ];
}
