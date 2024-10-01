part of "dynamic_qr_code_bloc.dart";

enum DynamicQrCodeStatus { initial, loaded, loading }

final class DynamicQrCodeDataState extends Equatable {
  DynamicQrCodeDataState(
      {this.hpaNumber,
      this.mobileNumber,
      this.amount,
      this.dynamicQrCodeStatus});

  String? hpaNumber;
  String? mobileNumber;
  String? amount;
  DynamicQrCodeStatus? dynamicQrCodeStatus;

  DynamicQrCodeDataState copyWith(
      {String? hpaNumber,
      String? mobileNumber,
      String? amount,
      bool? showLoader,
      DynamicQrCodeStatus? dynamicQrCodeStatus}) {
    return DynamicQrCodeDataState(
      hpaNumber: hpaNumber ?? this.hpaNumber,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      amount: amount ?? this.amount,
      dynamicQrCodeStatus: dynamicQrCodeStatus ?? this.dynamicQrCodeStatus,
    );
  }

  @override
  List<Object?> get props =>
      [hpaNumber, mobileNumber, amount, dynamicQrCodeStatus];
}
