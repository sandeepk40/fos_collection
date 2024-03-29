import "package:equatable/equatable.dart";

class ReporteeEntity extends Equatable {
  String? name;
  String? sapCode;
  num? contractCount;

  ReporteeEntity({this.name, this.sapCode, this.contractCount = 0});

  @override
  List<Object?> get props => [name, sapCode, this.contractCount];
}
