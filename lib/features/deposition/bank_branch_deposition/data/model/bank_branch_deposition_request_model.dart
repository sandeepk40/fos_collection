
import "../../../unbatched_deposition/domain/entities/unbatched_payment_entity.dart";

class BankBranchDepositionRequestModel {
  String? pisNumber;
  int? pisAmount;
  int? totalNoOfReceipts;
  String? paymentMode;
  String? placeOfDeposit;
  String? branchName;
  String? branchCode;
  String? bankAccount;
  String? longitude;
  String? latitude;
  List<ReceiptDataEntity>? receiptDetails;

  BankBranchDepositionRequestModel(
      {this.pisNumber,
        this.pisAmount,
        this.totalNoOfReceipts,
        this.paymentMode,
        this.placeOfDeposit,
        this.branchName,
        this.branchCode,
        this.bankAccount,
        this.longitude,
        this.latitude,
        this.receiptDetails});
}
