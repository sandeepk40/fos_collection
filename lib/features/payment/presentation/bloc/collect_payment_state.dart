part of 'collect_payment_bloc.dart';

@immutable
abstract class CollectPaymentState extends Equatable {
  const CollectPaymentState();
}

class CollectPaymentDataState {
  CollectionPaymentEntity? paymentEntity;
  Key? key;
  bool? isSubmitEnable;
  CollectionPaymentFieldError? collectionPaymentFieldError;

  CollectPaymentDataState copyWith({
    Key? key,
    CollectionPaymentEntity? paymentEntity,
    CollectionPaymentFieldError? collectionPaymentFieldError,
    bool? isSubmitEnable,
  }) {
    return CollectPaymentDataState(
        key: key,
        paymentEntity: paymentEntity ?? this.paymentEntity,
        isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
        collectionPaymentFieldError:
            collectionPaymentFieldError ?? this.collectionPaymentFieldError);
  }

  CollectPaymentDataState(
      {this.key,
      this.paymentEntity,
      this.collectionPaymentFieldError,
      this.isSubmitEnable = false});

  @override
  List<Object?> get props => [key, paymentEntity, collectionPaymentFieldError];
}
