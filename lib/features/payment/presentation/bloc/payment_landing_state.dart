part of "payment_landing_bloc.dart";

@immutable
abstract class PaymentState extends Equatable {}

class PaymentDataState extends PaymentState {
  final PaymentHpaSearchEntity? paymentHpaSearchEntity;
  bool? noRecordFound;
  String? searchedHpaNumber;
  String? showMessage;

  PaymentDataState(
      {this.paymentHpaSearchEntity, this.noRecordFound, this.showMessage,this.searchedHpaNumber});

  @override
  List<Object?> get props =>
      [paymentHpaSearchEntity, noRecordFound, showMessage,searchedHpaNumber];
}
