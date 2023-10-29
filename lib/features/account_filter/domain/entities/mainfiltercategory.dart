
class MainFilterCategory {
  final String name;
  final String type;
  bool isSelected = false;
  final int viewType;
  int filterSelectedCount = 0;
  List<SubFilterCategory>? subCategories;
  int order = 0;

  MainFilterCategory({
    required this.name,
    required this.type,
    required this.subCategories,
    required this.viewType,
    required this.order,
    isSelected = false,
  });
}

class SubFilterCategory {
  final String name;
  //final String description;
  bool isSelected = false;

  SubFilterCategory({
    required this.name,
   // required this.description,
  });
}
