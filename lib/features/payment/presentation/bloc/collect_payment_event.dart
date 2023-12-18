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

  CollectPaymentFieldChangeEvent(
      {this.selectField,
      this.selectedFieldValue,
      this.denominationList,
      this.transactionList});

  @override
  List<Object?> get props =>
      [selectField, denominationList, transactionList];
}

class SearchIfscCodeEvent extends CollectPaymentEvent {
  String ifscCode;

  SearchIfscCodeEvent(this.ifscCode);

  @override
  List<Object?> get props => [];
}

class SubmitCollectPaymentEvent extends CollectPaymentEvent {
  SubmitCollectPaymentEvent();
  @override
  List<Object?> get props => [];
}

class InitialCollectPaymentEvent extends CollectPaymentEvent {
  @override
  List<Object?> get props => [];
}
