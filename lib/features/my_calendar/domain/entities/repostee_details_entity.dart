import "package:equatable/equatable.dart";

class ReporteeDetailsEntity extends Equatable {

  String name;
  bool? isSelected;

  ReporteeDetailsEntity({
    required this.name,
    this.isSelected
  });

  @override
  List<Object?> get props => [];

}