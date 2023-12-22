import "package:equatable/equatable.dart";

import "../../presentation/bloc/bank_branch_deposition_bloc.dart";

class BankBranchDepositionEntity with EquatableMixin {
  BankBranchDepositionEntity({
    required this.payInSlipNo,
    required this.payInSlipAmount,
    required this.totalNoOfReceipts,
    required this.paymentMode,
  });

  final int payInSlipNo;
  final double payInSlipAmount;
  final int totalNoOfReceipts;
  final String paymentMode;
  late PlaceOfDepositType placeOfDepositType;
  List<String> listBankBranchAndCode = [];

  @override
  List<Object?> get props => [
        payInSlipNo,
        payInSlipAmount,
        totalNoOfReceipts,
        paymentMode,
        placeOfDepositType,
        listBankBranchAndCode,
      ];
}
