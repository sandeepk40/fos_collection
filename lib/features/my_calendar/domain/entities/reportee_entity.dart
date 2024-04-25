import "package:equatable/equatable.dart";

class ReporteeEntity extends Equatable {
  String? name;
  String? sapCode;
  final num contractCount;

  ReporteeEntity({this.name, this.sapCode, num? contractCount = 0})
      : contractCount = contractCount ?? 0;

  @override
  List<Object?> get props => [name, sapCode, contractCount];
}
