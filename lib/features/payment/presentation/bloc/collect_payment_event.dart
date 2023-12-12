part of 'collect_payment_bloc.dart';

@immutable
abstract class CollectPaymentEvent extends Equatable{
  CollectPaymentEvent();
}
class CollectPaymentFieldChangeEvent extends CollectPaymentEvent{
  final List<DenominationEntity>? denominationList;
  final List<TransactionType>? transactionList;
  final CollectPaymentEnum? selectField;
  final String? selectedFieldValue;

  CollectPaymentFieldChangeEvent({
    this.selectField,
    this.selectedFieldValue,
    this.denominationList,
    this.transactionList,
  });

  @override
  List<Object?> get props => [selectField,denominationList,transactionList];
}
class initialCollectPaymentEvent extends CollectPaymentEvent{
  @override
  List<Object?> get props => [];

}

