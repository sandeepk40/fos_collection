import "package:equatable/equatable.dart";

class BankBranchDepositionEntity with EquatableMixin {
  BankBranchDepositionEntity({
    required this.payInSlipNo,
    required this.payInSlipAmount,
    required this.totalNoOFReceipts,
    required this.mode,
  });

  final int payInSlipNo;
  final double payInSlipAmount;
  final int totalNoOFReceipts;
  final String mode;
  late String placeOfDeposit;

  @override
  List<Object?> get props => [
        payInSlipNo,
        payInSlipAmount,
        totalNoOFReceipts,
        mode,
      ];
}
