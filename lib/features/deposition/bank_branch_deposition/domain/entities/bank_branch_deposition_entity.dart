import "package:equatable/equatable.dart";
import "package:image_picker/image_picker.dart";
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";
import "../../presentation/bloc/bank_branch_deposition_bloc.dart";

class BankBranchDepositionEntity with EquatableMixin {
  BankBranchDepositionEntity(
      {required this.payInSlipNo,
      required this.payInSlipAmount,
      required this.totalNoOfReceipts,
      required this.paymentMode,
      this.placeOfDepositType,
      this.listBankBranchAndCode,
      this.selectedAcknowledgmentSlipImage,
      this.receiptDetails});

  final String payInSlipNo;
  final double payInSlipAmount;
  final int totalNoOfReceipts;
  final String paymentMode;
  PlaceOfDepositType? placeOfDepositType;
  List<String>? listBankBranchAndCode;
  XFile? selectedAcknowledgmentSlipImage;
  List<ReceiptDataEntity>? receiptDetails;

  BankBranchDepositionEntity copyWith(
      {String? payInSlipNo,
      double? payInSlipAmount,
      int? totalNoOfReceipts,
      String? paymentMode,
      PlaceOfDepositType? placeOfDepositType,
      List<String>? listBankBranchAndCode,
      XFile? selectedAcknowledgmentSlipImage,
      List<ReceiptDataEntity>? receiptDetails}) {
    return BankBranchDepositionEntity(
        payInSlipNo: payInSlipNo ?? this.payInSlipNo,
        payInSlipAmount: payInSlipAmount ?? this.payInSlipAmount,
        totalNoOfReceipts: totalNoOfReceipts ?? this.totalNoOfReceipts,
        paymentMode: paymentMode ?? this.paymentMode,
        listBankBranchAndCode:
            listBankBranchAndCode ?? this.listBankBranchAndCode,
        placeOfDepositType: placeOfDepositType ?? this.placeOfDepositType,
        selectedAcknowledgmentSlipImage: selectedAcknowledgmentSlipImage ??
            this.selectedAcknowledgmentSlipImage,
        receiptDetails: receiptDetails ?? this.receiptDetails);
  }

  @override
  List<Object?> get props => [
        payInSlipNo,
        payInSlipAmount,
        totalNoOfReceipts,
        paymentMode,
        placeOfDepositType,
        listBankBranchAndCode,
        selectedAcknowledgmentSlipImage,
        receiptDetails
      ];
}
