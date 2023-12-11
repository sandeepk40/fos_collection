part of 'collect_payment_bloc.dart';

@immutable
abstract class CollectPaymentState extends Equatable {
const CollectPaymentState();
}

class CollectPaymentDataState  {
  CollectionPaymentEntity? paymentEntity;
  Key? key;

  CollectPaymentDataState copyWith({
    Key? key,
    CollectionPaymentEntity? paymentEntity,
  }){
    return CollectPaymentDataState(key: key ,
        paymentEntity: paymentEntity ?? this.paymentEntity
    );
    }

  bool isSubmitEnable = false;
  CollectPaymentDataState( {
    this.key,
    this.paymentEntity,
   }
      );

  @override

  List<Object?> get props => [key,paymentEntity];
}
