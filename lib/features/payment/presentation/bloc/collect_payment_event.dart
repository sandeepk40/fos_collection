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
  final bool? checkValidation;

  CollectPaymentFieldChangeEvent(
      {this.selectField,
      this.selectedFieldValue,
      this.denominationList,
      this.transactionList,
      this.checkValidation});

  @override
  List<Object?> get props =>
      [selectField, denominationList, transactionList, checkValidation];
}

class initialCollectPaymentEvent extends CollectPaymentEvent {
  @override
  List<Object?> get props => [];
}
