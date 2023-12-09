part of 'collect_payment_bloc.dart';

@immutable
abstract class CollectPaymentState extends Equatable {
const CollectPaymentState();
}

class CollectPaymentDataState extends CollectPaymentState {
  List<DenominationEntity>? denominationList=[];
  CollectionPaymentEntity? paymentEntity;
  Key? key;

  CollectPaymentDataState copyWith({
    Key? key,
    List<DenominationEntity>? denominationList,
    CollectionPaymentEntity? paymentEntity,
  }){
    return CollectPaymentDataState(key: key ,
        denominationList: denominationList ?? this.denominationList,
        paymentEntity: paymentEntity ?? this.paymentEntity
    );
    }

  bool isSubmitEnable = false;
  CollectPaymentDataState( {
    this.key,
    this.denominationList,
    this.paymentEntity,
   }
      );

  @override

  List<Object?> get props => [denominationList,paymentEntity];
}
