part of "dynamic_qr_code_bloc.dart";

sealed class DynamicQrCodeEvent extends Equatable {}

final class DynamicQrCodeDataEvent extends DynamicQrCodeEvent {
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

final class PaymentFailureEvent extends DynamicQrCodeEvent {
  PaymentFailureEvent();

  @override
  List<Object?> get props => [];
}
