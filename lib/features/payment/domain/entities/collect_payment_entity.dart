import "dart:core";
import "package:equatable/equatable.dart";
import "../../../common/master_config.dart";
import "../../../disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "collect_payment_enum.dart";
import "denomination_entity.dart";
import "source_of_fund_entity.dart";
import "transaction_type_entity.dart";

class CollectionPaymentEntity extends Equatable {
  List<TransactionTypeData>? transactionList = [];
  List<DenominationEntity>? denominationList = [];
  List<NestedConfigDropdown>? sourceOfFund = [];
  int? totalNoteAndCoins = 0;
  double? totalReceivedAmount = 0;
  String? paymentReceiptNumber = "";
  double? totalTransactionAmount = 0;
  double? amountToBeReturned = 0;
  String? accountHolderName;
  String? accountNumber;
  String confirmAccountNumber;
  String? ddNumber;
  String? chequeNumber;
  String? calenderDate;
  String? ifsc;
  String? bankName;
  String? branchName;
  String? branchId;
  String? depositorName;
  String? depositorMobileNumber;
  String? customerState;
  String? contactNumber;
  bool? isSubmit = false;
  RecordPtpEntity recordPtpEntity;
  CollectionPaymentFieldError? collectionPaymentFieldError;
  bool isContactUnverified;
  String? primaryContactNo;
  List<TransactionTypeData>? dueFinonetransactionList = [];
  bool? isAddTransactionButtonVisible;
  bool? isSourceOfFundEnable;
  SourceOfFundEntity? sourceOfFundEntity;

  CollectionPaymentEntity(
      {this.dueFinonetransactionList,
      this.isAddTransactionButtonVisible = true,
      this.transactionList,
      this.denominationList,
      this.totalNoteAndCoins = 0,
      this.totalReceivedAmount = 0,
      this.totalTransactionAmount = 0,
      this.amountToBeReturned,
      this.paymentReceiptNumber,
      this.isSubmit,
      required this.recordPtpEntity,
      this.accountHolderName = "",
      this.accountNumber = "",
      this.confirmAccountNumber = "",
      this.ddNumber = "",
      this.bankName = "",
      this.branchName = "",
      this.branchId = "",
      this.chequeNumber = "",
      this.calenderDate = "",
      this.depositorMobileNumber = "",
      this.customerState = "",
      this.depositorName = "",
      this.ifsc = "",
      this.contactNumber,
      this.collectionPaymentFieldError,
      this.isContactUnverified = false,
      this.primaryContactNo,
      this.sourceOfFund,
      this.isSourceOfFundEnable = false,
      this.sourceOfFundEntity});

  @override
  List<Object?> get props => [
        transactionList,
        denominationList,
        totalNoteAndCoins,
        totalReceivedAmount,
        totalTransactionAmount,
        amountToBeReturned,
        recordPtpEntity,
        isSubmit,
        accountHolderName,
        accountNumber,
        confirmAccountNumber,
        ddNumber,
        bankName,
        branchName,
        branchId,
        depositorMobileNumber,
        customerState,
        depositorName,
        chequeNumber,
        calenderDate,
        ifsc,
        paymentReceiptNumber,
        contactNumber,
        collectionPaymentFieldError,
        isContactUnverified,
        primaryContactNo,
        isContactUnverified,
        dueFinonetransactionList,
        isAddTransactionButtonVisible,
        sourceOfFund,
        isSourceOfFundEnable,
        sourceOfFundEntity
      ];
}

class CollectionPaymentFieldError extends Equatable {
  String errorMessage;
  CollectPaymentEnum collectPaymentEnum;

  CollectionPaymentFieldError(
      {required this.errorMessage, required this.collectPaymentEnum});

  @override
  List<Object?> get props => [errorMessage, collectPaymentEnum];
}
