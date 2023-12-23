part of 'dynamic_qr_code_bloc.dart';

@immutable
abstract class DynamicQrCodeEvent extends Equatable {}

class DynamicQrCodeDataEvent extends DynamicQrCodeEvent {
  String hpaNumber = "";
  String mobileNumber = "";
  String amount = "";

  DynamicQrCodeDataEvent(
      {required this.hpaNumber,
      required this.mobileNumber,
      required this.amount});

  @override
  List<Object?> get props => [hpaNumber, mobileNumber, amount];
}

class PaymentFailureEvent extends DynamicQrCodeEvent {
  PaymentFailureEvent();

  @override
  List<Object?> get props => [];
}
