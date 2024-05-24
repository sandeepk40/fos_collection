part of "verify_otp_bloc.dart";

abstract class VerifyOtpEvent extends Equatable {
  const VerifyOtpEvent();
}

class OnOtpStartTimer extends VerifyOtpEvent {
  OnOtpStartTimer();

  @override
  List<Object?> get props => [];
}

class OnResendOtp extends VerifyOtpEvent {
  final String mobileNumber;

  OnResendOtp(this.mobileNumber);

  @override
  List<Object?> get props => [mobileNumber];
}

class OnVerifyOtpForPrimaryNo extends VerifyOtpEvent {
  final String pin;
  final String mobileNumber;
  final String hpaNumber;
  final AddressEntity? primaryAddressEntity;

  OnVerifyOtpForPrimaryNo(
      this.pin, this.mobileNumber, this.hpaNumber, this.primaryAddressEntity);

  @override
  List<Object?> get props => [pin, mobileNumber];
}

class TimerTicked extends VerifyOtpEvent {
  TimerTicked();

  @override
  List<Object?> get props => [];
}
