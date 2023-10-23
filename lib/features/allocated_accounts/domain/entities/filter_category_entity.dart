
class FilterCategoryEntity{
  String categoryName;
  String catgeoryId;
  int count;
  FilterCategoryType? filterCategoryType;
  bool isSelected;
  FilterCategoryEntity({required this.categoryName, this.catgeoryId = '',this.filterCategoryType = FilterCategoryType.none,this.isSelected = false,this.count = 0});
}

enum FilterCategoryType{
  filter,
  sort,
  none
}