import "package:database/master/tables/bank_master.dart";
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
      this.bankName,
      this.bankBranch,
      this.bankBranchCode,
      this.placeOfDepositType,
      this.listBankMasterDB,
      this.listBankBranchAndCode,
      this.selectedAcknowledgmentSlipImage,
      this.receiptDetails});

  final String payInSlipNo;
  final double payInSlipAmount;
  final int totalNoOfReceipts;
  final String paymentMode;
  String? bankName;
  String? bankBranch;
  String? bankBranchCode;
  PlaceOfDepositType? placeOfDepositType;
  List<BankMasterDB>? listBankMasterDB;
  List<String>? listBankBranchAndCode;
  XFile? selectedAcknowledgmentSlipImage;
  List<ReceiptDataEntity>? receiptDetails;

  BankBranchDepositionEntity copyWith(
      {String? payInSlipNo,
      double? payInSlipAmount,
      int? totalNoOfReceipts,
      String? paymentMode,
      String? bankName,
      String? bankBranch,
      String? bankBranchCode,
      PlaceOfDepositType? placeOfDepositType,
      List<BankMasterDB>? listBankMasterDB,
      List<String>? listBankBranchAndCode,
      XFile? selectedAcknowledgmentSlipImage,
      List<ReceiptDataEntity>? receiptDetails}) {
    return BankBranchDepositionEntity(
        payInSlipNo: payInSlipNo ?? this.payInSlipNo,
        payInSlipAmount: payInSlipAmount ?? this.payInSlipAmount,
        totalNoOfReceipts: totalNoOfReceipts ?? this.totalNoOfReceipts,
        paymentMode: paymentMode ?? this.paymentMode,
        bankName: bankName ?? this.bankName,
        bankBranch: bankBranch ?? this.bankBranch,
        bankBranchCode: bankBranchCode ?? this.bankBranchCode,
        listBankMasterDB: listBankMasterDB ?? this.listBankMasterDB,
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
