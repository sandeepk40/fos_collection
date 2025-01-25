import "package:equatable/equatable.dart";

class SourceOfFundDropdownEntity extends Equatable {
  final int? id;
  final String? selectedDropDownValue;
  SourceOfFundDropdownEntity({this.id, this.selectedDropDownValue});

  SourceOfFundDropdownEntity copyWith(
      {int? id, String? selectedDropDownValue}) {
    return SourceOfFundDropdownEntity(
        id: id ?? this.id,
        selectedDropDownValue:
            selectedDropDownValue ?? this.selectedDropDownValue);
  }

  @override
  List<Object?> get props => [id, selectedDropDownValue];
}
