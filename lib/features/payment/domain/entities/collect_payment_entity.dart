import "dart:core";

import "package:equatable/equatable.dart";
import "package:fos_collection/features/payment/domain/entities/transaction_type_entity.dart";
import "denomination_entity.dart";

class CollectionPaymentEntity extends Equatable{
  List<DenominationEntity>? denominationList =[];
  String? hpaNumber = "123123";
  String? totalOverdueAmount = "432342";
  String? paymentMode = "Cash";
  String? mobilenumber = "";
  List<String>? transactionTypeDropdownList =[];
  List<TransactionType>? transactionList =[];

  CollectionPaymentEntity({
    this.denominationList,
    this.hpaNumber,
    this.totalOverdueAmount,
    this.paymentMode,
    this.mobilenumber,
    this.transactionTypeDropdownList,
    this.transactionList,
});

  @override
  List<Object?> get props => [
    denominationList,
    hpaNumber,
    totalOverdueAmount,
    paymentMode,
    mobilenumber,
    transactionTypeDropdownList,
    transactionList,
  ];
}