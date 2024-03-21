import "package:equatable/equatable.dart";

class ReporteeEntity extends Equatable {
  String? name;
  String? sapCode;

  ReporteeEntity({this.name, this.sapCode});

  @override
  List<Object?> get props => [name, sapCode];
}
