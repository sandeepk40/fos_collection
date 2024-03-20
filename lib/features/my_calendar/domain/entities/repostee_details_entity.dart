import "package:equatable/equatable.dart";

class ReporteeDetailsEntity extends Equatable {
  String? name;
  String? sapCode;

  ReporteeDetailsEntity({this.name, this.sapCode});

  @override
  List<Object?> get props => [name, sapCode];
}
