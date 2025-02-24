part of "verify_otp_bloc.dart";

sealed class VerifyOtpEvent extends Equatable {
  const VerifyOtpEvent();
}

final class OnOtpStartTimer extends VerifyOtpEvent {
  final AddContactNumberOperations? addContactNumberOperations;
  OnOtpStartTimer({this.addContactNumberOperations});

  @override
  List<Object?> get props => [addContactNumberOperations];
}

final class OnResendOtp extends VerifyOtpEvent {
  final String mobileNumber;

  OnResendOtp(this.mobileNumber);

  @override
  List<Object?> get props => [mobileNumber];
}

final class AlternateNumberOtpGenerateEvent extends VerifyOtpEvent {
  final String mobileNumber;

  AlternateNumberOtpGenerateEvent(this.mobileNumber);

  @override
  List<Object?> get props => [mobileNumber];
}

final class OnVerifyOtpForPrimaryNo extends VerifyOtpEvent {
  final String pin;
  final String mobileNumber;
  final String hpaNumber;
  final AddressEntity? primaryAddressEntity;
  final List<ContactNumberEntity> contactNumberEntity;
  final bool isUnverified;
  final bool verify;

  OnVerifyOtpForPrimaryNo({
    required this.pin,
    required this.mobileNumber,
    required this.hpaNumber,
    required this.primaryAddressEntity,
    required this.contactNumberEntity,
    required this.isUnverified,
    required this.verify,
  });

  @override
  List<Object?> get props => [pin, mobileNumber];
}

final class TimerTicked extends VerifyOtpEvent {
  TimerTicked();

  @override
  List<Object?> get props => [];
}
