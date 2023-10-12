
class FilterCategoryEntity{
  String categoryName;
  String catgeoryId;
  String count;
  String icon;
  bool isSelected;
  FilterCategoryEntity({required this.categoryName, this.catgeoryId = '',this.icon = '',this.isSelected = false,this.count = ''});
}