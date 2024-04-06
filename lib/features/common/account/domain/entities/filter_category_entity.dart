
import "package:equatable/equatable.dart";

class FilterCategoryEntity extends Equatable {
  String categoryName;
  String categoryId;
  int count;
  FilterCategoryType? filterCategoryType;
  bool isSelected;
  FilterCategoryEntity({required this.categoryName, this.categoryId = "",this.filterCategoryType = FilterCategoryType.none,this.isSelected = false,this.count = 0});

  @override
  List<Object?> get props => [
    categoryName,
    categoryId,
    count,
    filterCategoryType,
    isSelected,
  ];
}

enum FilterCategoryType{
  filter,
  sort,
  filterByFE,
  none
}