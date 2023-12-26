import "package:equatable/equatable.dart";
import "package:image_picker/image_picker.dart";

import "../../presentation/bloc/bank_branch_deposition_bloc.dart";

class BankBranchDepositionEntity with EquatableMixin {
  BankBranchDepositionEntity(
      {required this.payInSlipNo,
      required this.payInSlipAmount,
      required this.totalNoOfReceipts,
      required this.paymentMode,
      this.selectedAcknowledgmentSlipImage,
      this.placeOfDepositType});

  final int payInSlipNo;
  final double payInSlipAmount;
  final int totalNoOfReceipts;
  final String paymentMode;
  PlaceOfDepositType? placeOfDepositType;
  List<String> listBankBranchAndCode = [];
  XFile? selectedAcknowledgmentSlipImage;

  @override
  List<Object?> get props => [
        payInSlipNo,
        payInSlipAmount,
        totalNoOfReceipts,
        paymentMode,
        placeOfDepositType,
        listBankBranchAndCode,
        selectedAcknowledgmentSlipImage
      ];
}
