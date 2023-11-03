
class CategoryEntity {
  final String name;
  final String type;
  bool isSelected = false;
  final int viewType;
  int filterSelectedCount = 0;
  List<SubCategoryEntity>? subCategories;
  int order = 0;

  CategoryEntity({
    required this.name,
    required this.type,
    required this.subCategories,
    required this.viewType,
    required this.order,
    isSelected = false,
  });
}

class SubCategoryEntity {
  final String name;
  bool isSelected = false;

  SubCategoryEntity({
    required this.name
  });
}
