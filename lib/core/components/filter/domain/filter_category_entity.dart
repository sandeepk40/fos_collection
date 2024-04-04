import "package:equatable/equatable.dart";

class FilterCategoryEntity extends Equatable {
  final String name;
  final String type;
  bool isSelected = false;
  final int viewType;
  int filterSelectedCount = 0;
  List<FilterSubCategoryEntity>? subCategories;
  int order = 0;

  FilterCategoryEntity({
    required this.name,
    required this.type,
    required this.subCategories,
    required this.viewType,
    required this.order,
    isSelected = false,
  });

  @override
  List<Object?> get props =>
      [name, type, subCategories, viewType, order, filterSelectedCount,isSelected];
}

class FilterSubCategoryEntity extends Equatable {
  final String name;
  bool isApplied;
  bool isOptionSelected;

  FilterSubCategoryEntity(
      {required this.name,
      this.isApplied = false,
      this.isOptionSelected = false});
  @override
  List<Object?> get props => [
        name,
        isApplied,
        isOptionSelected,
      ];
}
