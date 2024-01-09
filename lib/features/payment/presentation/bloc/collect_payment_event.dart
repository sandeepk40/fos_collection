part of 'collect_payment_bloc.dart';

@immutable
abstract class CollectPaymentEvent extends Equatable {
  CollectPaymentEvent();
}

class CollectPaymentFieldChangeEvent extends CollectPaymentEvent {
  final List<DenominationEntity>? denominationList;
  final List<TransactionType>? transactionList;
  final CollectPaymentEnum? selectField;
  final String? selectedFieldValue;
  final ContactNumberEntity? contactNumberEntity;

  CollectPaymentFieldChangeEvent(
      {this.selectField,
      this.selectedFieldValue,
      this.denominationList,
      this.contactNumberEntity,
      this.transactionList});

  @override
  List<Object?> get props => [
        selectField,
        denominationList,
        transactionList,
        selectedFieldValue,
        contactNumberEntity
      ];
}

class TransactionListEvent extends CollectPaymentEvent {
  bool isAdd;
  bool isDelete;
  String value;

  TransactionListEvent(
      {this.isAdd = false, this.isDelete = false, this.value = ""});

  @override
  List<Object?> get props => [isAdd, isDelete, value];
}

class PaymentOverDueInfoTappedEvent extends CollectPaymentEvent {
  @override
  List<Object?> get props => [];
}

class DenominationListEvent extends CollectPaymentEvent {
  bool isAdd;
  bool isDelete;
  String value;

  DenominationListEvent(
      {this.isAdd = false, this.isDelete = false, this.value = ""});

  @override
  List<Object?> get props => [value, isAdd, isDelete];
}

class SearchIfscCodeEvent extends CollectPaymentEvent {
  String ifscCode;

  SearchIfscCodeEvent(this.ifscCode);

  @override
  List<Object?> get props => [];
}

class FailurePaymentEvent extends CollectPaymentEvent {
  String errorMessage;

  FailurePaymentEvent({required this.errorMessage});

  @override
  List<Object?> get props => [errorMessage];
}

class SubmitCollectPaymentEvent extends CollectPaymentEvent {
  final bool callRecordMomApi;

  SubmitCollectPaymentEvent({this.callRecordMomApi = false});

  @override
  List<Object?> get props => [];
}

class InitialCollectPaymentEvent extends CollectPaymentEvent {
  InitialCollectPaymentEvent({this.recordPtpEntity});
  RecordPtpEntity? recordPtpEntity;

  @override
  List<Object?> get props => [recordPtpEntity];
}

class CheckAllDeniedRestrictionCollectPaymentEvent extends CollectPaymentEvent {
  @override
  List<Object?> get props => [];
}
