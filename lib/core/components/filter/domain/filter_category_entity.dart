import "package:equatable/equatable.dart";

class FilterCategoryEntity extends Equatable {
  String categoryName;
  FilterCategoryType? filterCategoryType;
  FilterCategoryEntity(
      {required this.categoryName,
      this.filterCategoryType = FilterCategoryType.none});

  @override
  List<Object?> get props => [
        categoryName,
        filterCategoryType,
      ];
}

enum FilterCategoryType { filter, sort,filterByFE, none }
