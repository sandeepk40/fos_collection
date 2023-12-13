import "dart:core";

import "package:equatable/equatable.dart";
import "package:fos_collection/features/payment/domain/entities/collect_payment_enum.dart";
import "package:fos_collection/features/payment/domain/entities/transaction_type_entity.dart";
import "../../../record_ptp/domain/entities/record_ptp_entity.dart";
import "denomination_entity.dart";

class CollectionPaymentEntity extends Equatable {
  String? hpaNumber = "123123";
  String? totalOverdueAmount = "432342";
  String? paymentMode = "Cash";
  String? mobilenumber = "";
  int? amountToBeCollected = 0;
  int? amountToBeReturned = 0;
  List<String>? transactionTypeDropdownList = [];
  List<TransactionType>? transactionList = [];
  List<DenominationEntity>? denominationList = [];
  int? totalNoteAndCoins = 0;
  int? totalReceivedAmount = 0;
  int? totalTransactionAmount = 0;
  String? amountToBeRefunded = "0";
  String accountHolderName;
  String accountNumber;
  String confirmAccountNumber;
  String ddNumber;
  String chequeNumber;
  String calenderDate;
  String ifsc;
  String bankName;
  bool? isSubmit = false;
  RecordPtpEntity? recordPtpEntity;
  CollectionPaymentFieldError? collectionPaymentFieldError;

  CollectionPaymentEntity({
    this.hpaNumber,
    this.totalOverdueAmount,
    this.paymentMode,
    this.mobilenumber,
    this.transactionTypeDropdownList,
    this.transactionList,
    this.denominationList,
    this.totalNoteAndCoins,
    this.totalReceivedAmount,
    this.totalTransactionAmount,
    this.amountToBeRefunded,
    this.isSubmit,
    this.recordPtpEntity,
    this.accountHolderName = "",
    this.accountNumber = "",
    this.confirmAccountNumber = "",
    this.ddNumber = "",
    this.bankName = "",
    this.chequeNumber = "",
    this.calenderDate = "",
    this.ifsc = "",
    this.collectionPaymentFieldError
  });

  CollectionPaymentEntity copyWith(
    String? hpaNumber,
    String? totalOverdueAmount,
    String? paymentMode,
    String? mobilenumber,
    List<String>? transactionTypeDropdownList,
    List<TransactionType>? transactionList,
    List<DenominationEntity>? denominationList,
    int? totalNoteAndCoins,
    int? totalReceivedAmount,
    int? totalTransactionAmount,
    String? amountToBeRefunded,
    String? accountHolderName,
    String? accountNumber,
    String? confirmAccountNumber,
    String? ddNumber,
    String? chequeNumber,
    String? calenderDate,
    String? ifsc,
    bool? isSubmit,
  ) {
    return CollectionPaymentEntity(
      hpaNumber: hpaNumber ?? this.hpaNumber,
      totalOverdueAmount: totalOverdueAmount ?? this.totalOverdueAmount,
      paymentMode: paymentMode ?? this.paymentMode,
      mobilenumber: mobilenumber ?? this.mobilenumber,
      transactionTypeDropdownList:
          transactionTypeDropdownList ?? this.transactionTypeDropdownList,
      transactionList: transactionList ?? this.transactionList,
      denominationList: denominationList ?? this.denominationList,
      totalNoteAndCoins: totalNoteAndCoins ?? this.totalNoteAndCoins,
      totalReceivedAmount: totalReceivedAmount ?? this.totalReceivedAmount,
      totalTransactionAmount:
          totalTransactionAmount ?? this.totalTransactionAmount,
      amountToBeRefunded: amountToBeRefunded ?? this.amountToBeRefunded,
      isSubmit: isSubmit ?? this.isSubmit,
      accountHolderName: accountHolderName ?? this.accountHolderName,
      accountNumber: accountNumber ?? this.accountNumber,
      confirmAccountNumber: confirmAccountNumber ?? this.confirmAccountNumber,
      ddNumber: ddNumber ?? this.ddNumber,
      chequeNumber: chequeNumber ?? this.chequeNumber,
      ifsc: ifsc ?? this.ifsc,
    );
  }

  @override
  List<Object?> get props => [
        hpaNumber,
        totalOverdueAmount,
        paymentMode,
        mobilenumber,
        transactionTypeDropdownList,
        transactionList,
        denominationList,
        totalNoteAndCoins,
        totalReceivedAmount,
        totalTransactionAmount,
        amountToBeRefunded,
        isSubmit,
        accountHolderName,
        accountNumber,
        confirmAccountNumber,
        ddNumber,
        chequeNumber,
        calenderDate,
        ifsc,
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
