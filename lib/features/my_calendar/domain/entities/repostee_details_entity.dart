import "package:equatable/equatable.dart";

class ReporteeDetailsEntity extends Equatable {

  String? name;
  String? sapCode;
  bool? isSelected;

  ReporteeDetailsEntity({
    this.name,
    this.sapCode,
    this.isSelected
  });

  @override
  List<Object?> get props => [];

}