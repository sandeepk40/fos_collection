import "package:equatable/equatable.dart";

class CategoryEntity extends Equatable {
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

  @override
  List<Object?> get props => [
        name,
        type,
        subCategories,
        viewType,
        order,
        filterSelectedCount,
        isSelected
      ];
}

class SubCategoryEntity extends Equatable {
  final String name;
  bool isApplied;
  bool isOptionSelected;
  String sapCode;

  SubCategoryEntity(
      {required this.name,
      this.isApplied = false,
      this.isOptionSelected = false,
      this.sapCode = ""});

  @override
  List<Object?> get props => [name, isApplied, isOptionSelected, sapCode];
}
