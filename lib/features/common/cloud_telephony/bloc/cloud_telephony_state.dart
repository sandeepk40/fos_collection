part of "cloud_telephony_bloc.dart";

enum CloudTelephonyStateStatus {
  initial,
  callFunctionLoading,
  callApiSuccess,
  contactListBottomSheet,
  callFailure,
  noDataFound,
  failure,
  callInProgress,
  callStarted,
  callNotConnected,
  callCompleted,
  callStatusFailure,
  noAgentNumberFound,
  none,
}

sealed class CloudTelephonyState extends Equatable {
  const CloudTelephonyState();

  @override
  List<Object?> get props => <Object?>[];
}

final class CloudTelephonyDataState extends CloudTelephonyState {
  const CloudTelephonyDataState({
    this.message = "",
    this.contactNumberListEntity = const [],
    this.status = CloudTelephonyStateStatus.none,
    this.callId = "",
    this.key,
    this.hasMultipleContactNumbers = false,
    this.hpaNumber = "",
  });

  final String? message;
  final List<ContactNumberEntity> contactNumberListEntity;
  final CloudTelephonyStateStatus status;
  final String? callId;
  final Key? key;
  final bool? hasMultipleContactNumbers;
  final String? hpaNumber;

  CloudTelephonyDataState copyWith(
      {String? message,
      List<ContactNumberEntity>? contactNumberListEntity,
      CloudTelephonyStateStatus? status,
      String? callId,
      bool? hasMultipleContactNumbers,
      String? hpaNumber,
      Key? key}) {
    return CloudTelephonyDataState(
        contactNumberListEntity:
            contactNumberListEntity ?? this.contactNumberListEntity,
        status: status ?? this.status,
        callId: callId ?? this.callId,
        message: message ?? this.message,
        hasMultipleContactNumbers:
            hasMultipleContactNumbers ?? this.hasMultipleContactNumbers,
        hpaNumber: hpaNumber ?? this.hpaNumber,
        key: key ?? this.key);
  }

  @override
  List<Object?> get props => <Object?>[
        contactNumberListEntity,
        status,
        callId,
        hasMultipleContactNumbers,
        hpaNumber,
        key,
        message
      ];
}
