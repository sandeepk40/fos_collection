
class FilterCategoryEntity{
  String categoryName;
  String catgeoryId;
  String count;
  FilterCategoryType? filterCategoryType;
  bool isSelected;
  FilterCategoryEntity({required this.categoryName, this.catgeoryId = '',this.filterCategoryType = FilterCategoryType.none,this.isSelected = false,this.count = ''});
}

enum FilterCategoryType{
  filter,
  sort,
  none
}