part of "collect_payment_bloc.dart";

sealed class CollectPaymentEvent extends Equatable {
  CollectPaymentEvent();
}

final class CollectPaymentFieldChangeEvent extends CollectPaymentEvent {
  final List<DenominationEntity>? denominationList;
  final List<TransactionTypeData>? transactionList;
  final CollectPaymentEnum? selectField;
  final String? selectedFieldValue;
  final int? selectedContactNumberIndex;

  CollectPaymentFieldChangeEvent(
      {this.selectField,
      this.selectedFieldValue,
      this.denominationList,
      this.selectedContactNumberIndex,
      this.transactionList});

  @override
  List<Object?> get props => [
        selectField,
        denominationList,
        transactionList,
        selectedFieldValue,
        selectedContactNumberIndex
      ];
}

final class TransactionListEvent extends CollectPaymentEvent {
  bool isAdd;
  bool isDelete;
  TransactionTypeData? value;
  int? listLength;
  int? transactionListLenth;
  TransactionListEvent(
      {this.isAdd = false,
      this.isDelete = false,
      this.value,
      this.listLength,
      this.transactionListLenth});

  @override
  List<Object?> get props =>
      [isAdd, isDelete, value, listLength, transactionListLenth];
}

final class PaymentOverDueInfoTappedEvent extends CollectPaymentEvent {
  @override
  List<Object?> get props => [];
}

final class DenominationListEvent extends CollectPaymentEvent {
  bool isAdd;
  bool isDelete;
  String value;

  DenominationListEvent(
      {this.isAdd = false, this.isDelete = false, this.value = ""});

  @override
  List<Object?> get props => [value, isAdd, isDelete];
}

final class SearchIfscCodeEvent extends CollectPaymentEvent {
  String ifscCode;

  SearchIfscCodeEvent(this.ifscCode);

  @override
  List<Object?> get props => [];
}

final class FailurePaymentEvent extends CollectPaymentEvent {
  String errorMessage;

  FailurePaymentEvent({required this.errorMessage});

  @override
  List<Object?> get props => [errorMessage];
}

final class SubmitCollectPaymentEvent extends CollectPaymentEvent {
  final bool callRecordMomApi;

  SubmitCollectPaymentEvent({this.callRecordMomApi = false});

  @override
  List<Object?> get props => [];
}

final class DisableSubmitButtonEvent extends CollectPaymentEvent {
  @override
  List<Object?> get props => [];
}

final class InitialCollectPaymentEvent extends CollectPaymentEvent {
  InitialCollectPaymentEvent({this.recordPtpEntity});
  RecordPtpEntity? recordPtpEntity;

  @override
  List<Object?> get props => [recordPtpEntity];
}

final class AddNewContactEvent extends CollectPaymentEvent {
  @override
  List<Object?> get props => [];
}

final class SourceOfFund extends CollectPaymentEvent {
  final String? selectedSourceOfFund;
  SourceOfFund({required this.selectedSourceOfFund});

  
  @override
  List<Object?> get props => [selectedSourceOfFund];
}
