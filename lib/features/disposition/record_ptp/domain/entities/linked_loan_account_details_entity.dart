import "package:equatable/equatable.dart";

class LinkedLoanAccountDetailsEntity extends Equatable {
  LinkedLoanAccountDetailsEntity({
    this.linkedLoanCount,
  });
  int? linkedLoanCount;

  @override
  List<Object?> get props => [
        linkedLoanCount,
      ];
}
