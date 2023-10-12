class MainFilterCategoryEntity {
  final String name;
  bool isSelected = false;
  final int viewType;
  int filterSelectedCount = 0;
  List<SubFilterCategory>? subCategories;
  final Price? priceObj;

  MainFilterCategoryEntity({
    required this.name,
    required this.subCategories,
    required this.viewType,
    this.priceObj,
    isSelected = false,
  });
}

class SubFilterCategory {
  final String name;
  final String description;
  bool isSelected = false;

  SubFilterCategory({
    required this.name,
    required this.description,
  });
}

class Price {
   double minPriceValue;
   double maxPriceValue;
  final double minPriceRange;
  final double maxPriceRange;

  Price(this.minPriceValue, this.maxPriceValue, this.minPriceRange, this.maxPriceRange);
}
