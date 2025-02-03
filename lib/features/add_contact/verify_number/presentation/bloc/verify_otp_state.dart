part of "verify_otp_bloc.dart";

enum VerifyOtpStatus {
  popScreen,
  loading,
  none,
}

enum VerifyOtpToastMessage { noInternet, failure }

enum VerifyOtpAlert {
  maxOTPattempt,
  maxVerifyAttempt,
  otpExpired,
  otpPrimaryVerified,
  otpPrimaryFailed,
  success,
}

final class VerifyOtpDataState extends Equatable {
  VerifyOtpDataState copyWith({
    final VerifyOtpStatus? status,
    final int? key,
    final VerifyOtpAlert? alert,
    final VerifyOtpToastMessage? toastMessage,
    final bool? isShowLoader,
    final bool? isOtpResend,
    final bool? isPrimaryOtpVerified,
    final int? otpExpiryDurationMinute,
    final int? otpExpiryDurationSecond,
    final bool? isApiCall,
    final AddContactNumberOperations? addContactNumberOperations,
  }) {
    return VerifyOtpDataState(
      key: key ?? this.key,
      status: status ?? this.status,
      alert: alert,
      addContactNumberOperations:
          addContactNumberOperations ?? this.addContactNumberOperations,
      toastMessage: toastMessage,
      isShowLoader: isShowLoader ?? this.isShowLoader,
      isOtpResend: isOtpResend ?? this.isOtpResend,
      isApiCall: isApiCall ?? this.isApiCall,
      isPrimaryOtpVerified: isPrimaryOtpVerified ?? this.isPrimaryOtpVerified,
      otpExpiryDurationMinute:
          otpExpiryDurationMinute ?? this.otpExpiryDurationMinute,
      otpExpiryDurationSecond:
          otpExpiryDurationSecond ?? this.otpExpiryDurationSecond,
    );
  }

  final VerifyOtpStatus? status;
  final int? key;
  final VerifyOtpAlert? alert;
  final VerifyOtpToastMessage? toastMessage;
  final bool? isShowLoader;
  final bool? isOtpResend;
  final bool? isPrimaryOtpVerified;
  final int? otpExpiryDurationMinute;
  final int? otpExpiryDurationSecond;
  final bool? isApiCall;
  final AddContactNumberOperations? addContactNumberOperations;

  const VerifyOtpDataState({
    this.key,
    this.status,
    this.alert,
    this.toastMessage,
    this.isShowLoader,
    this.isOtpResend,
    this.addContactNumberOperations,
    this.isPrimaryOtpVerified,
    this.otpExpiryDurationMinute,
    this.isApiCall,
    this.otpExpiryDurationSecond,
  });

  @override
  List<Object?> get props => [
        key,
        alert,
        toastMessage,
        status,
        isShowLoader,
        isOtpResend,
        isPrimaryOtpVerified,
        otpExpiryDurationMinute,
        otpExpiryDurationSecond,
        isApiCall,
        addContactNumberOperations
      ];
}
