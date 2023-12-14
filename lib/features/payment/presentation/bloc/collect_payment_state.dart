part of 'collect_payment_bloc.dart';

@immutable
abstract class CollectPaymentState extends Equatable {
  const CollectPaymentState();
}

class CollectPaymentDataState {
  CollectionPaymentEntity? paymentEntity;
  Key? key;
  bool? isSubmitEnable;
  List<CollectionPaymentFieldError>? listCollectionPaymentFieldError;

  CollectPaymentDataState copyWith({
    Key? key,
    CollectionPaymentEntity? paymentEntity,
    List<CollectionPaymentFieldError>? listCollectionPaymentFieldError,
    bool? isSubmitEnable,
  }) {
    return CollectPaymentDataState(
        key: key,
        paymentEntity: paymentEntity ?? this.paymentEntity,
        isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
        listCollectionPaymentFieldError: listCollectionPaymentFieldError);
  }

  CollectPaymentDataState(
      {this.key,
      this.paymentEntity,
      this.listCollectionPaymentFieldError,
      this.isSubmitEnable = false});

  @override
  List<Object?> get props => [key, paymentEntity, listCollectionPaymentFieldError];
}
