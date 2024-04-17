import "package:equatable/equatable.dart";

class LinkedLoanExecutiveListEntity with EquatableMixin {
  List<LinkedLoanExecutiveEntity> linkedLoanExecutiveList;

  LinkedLoanExecutiveListEntity({required this.linkedLoanExecutiveList});

  @override
  List<Object?> get props => [linkedLoanExecutiveList];
}

class LinkedLoanExecutiveEntity with EquatableMixin {
  final String? executiveName;
  final String? executiveContactNumber;
  final String? executiveSapCode;

  LinkedLoanExecutiveEntity(
      {this.executiveName, this.executiveContactNumber, this.executiveSapCode});

  @override
  List<Object?> get props =>
      [executiveName, executiveContactNumber, executiveSapCode];
}
