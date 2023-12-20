import "dart:core";

import "package:equatable/equatable.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_enum.dart";
import "package:fos_collection/features/payment/domain/entities/transaction_type_entity.dart";
import "../../../record_ptp/domain/entities/record_ptp_entity.dart";
import "denomination_entity.dart";

class CollectionPaymentEntity extends Equatable {
  List<TransactionType>? transactionList = [];
  List<DenominationEntity>? denominationList = [];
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
  String? contactNumber;
  bool? isSubmit = false;
  RecordPtpEntity recordPtpEntity;
  CollectionPaymentFieldError? collectionPaymentFieldError;

  CollectionPaymentEntity(
      {this.transactionList,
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
      this.chequeNumber = "",
      this.calenderDate = "",
      this.ifsc = "",
      this.contactNumber,
      this.collectionPaymentFieldError});

  CollectionPaymentEntity copyWith(
    String? hpaNumber,
    String? totalOverdueAmount,
    List<String>? transactionTypeDropdownList,
    List<TransactionType>? transactionList,
    List<DenominationEntity>? denominationList,
    int? totalNoteAndCoins,
    double? totalReceivedAmount,
    double? totalTransactionAmount,
    double? amountToBeReturned,
    String? accountHolderName,
    String? accountNumber,
    String? confirmAccountNumber,
    String? ddNumber,
    String? chequeNumber,
    String? calenderDate,
    String? paymentReceiptNumber,
    String? ifsc,
    String? contactNumber,
    bool? isSubmit,
  ) {
    return CollectionPaymentEntity(
      transactionList: transactionList ?? this.transactionList,
      denominationList: denominationList ?? this.denominationList,
      totalNoteAndCoins: totalNoteAndCoins ?? this.totalNoteAndCoins,
      paymentReceiptNumber: paymentReceiptNumber ?? this.paymentReceiptNumber,
      totalReceivedAmount: totalReceivedAmount ?? this.totalReceivedAmount,
      totalTransactionAmount:
          totalTransactionAmount ?? this.totalTransactionAmount,
      amountToBeReturned: amountToBeReturned ?? this.amountToBeReturned,
      isSubmit: isSubmit ?? this.isSubmit,
      accountHolderName: accountHolderName ?? this.accountHolderName,
      accountNumber: accountNumber ?? this.accountNumber,
      confirmAccountNumber: confirmAccountNumber ?? this.confirmAccountNumber,
      ddNumber: ddNumber ?? this.ddNumber,
      chequeNumber: chequeNumber ?? this.chequeNumber,
      ifsc: ifsc ?? this.ifsc,
      contactNumber: contactNumber ?? this.contactNumber,
      recordPtpEntity: this.recordPtpEntity,
    );
  }

  @override
  List<Object?> get props => [
        transactionList,
        denominationList,
        totalNoteAndCoins,
        totalReceivedAmount,
        totalTransactionAmount,
        amountToBeReturned,
        isSubmit,
        accountHolderName,
        accountNumber,
        confirmAccountNumber,
        ddNumber,
        chequeNumber,
        calenderDate,
        ifsc,
        paymentReceiptNumber,
        contactNumber,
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
