part of 'payment_bloc.dart';

@immutable
abstract class PaymentState extends Equatable {}

class PaymentDataState extends PaymentState {
  final PaymentHpaSearchEntity? paymentHpaSearchEntity;
  bool? noRecordFound;
  String? showMessage;

  PaymentDataState(
      {this.paymentHpaSearchEntity, this.noRecordFound, this.showMessage});

  @override
  List<Object?> get props => [paymentHpaSearchEntity];
}
