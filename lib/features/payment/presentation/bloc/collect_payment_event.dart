part of 'collect_payment_bloc.dart';

@immutable
abstract class CollectPaymentEvent extends Equatable{
  CollectPaymentEvent();
}
class CollectPaymentFieldChangeEvent extends CollectPaymentEvent{
  final List<DenominationEntity>? denominationList;
  final CollectPaymentEnum? selectField;
  CollectPaymentFieldChangeEvent({
    this.selectField,
    this.denominationList,
  });

  @override
  List<Object?> get props => [denominationList];


}

