part of "cloud_telephony_bloc.dart";

sealed class CloudTelephonyEvent extends Equatable {
  const CloudTelephonyEvent();

  @override
  List<Object> get props => [];
}

final class DecideOnlineCallEvent extends CloudTelephonyEvent {
  final List<ContactNumberEntity> contactNumberEntity;
  final String hpaNumber;
  const DecideOnlineCallEvent(
      {required this.contactNumberEntity, required this.hpaNumber});

  @override
  List<Object> get props => [contactNumberEntity, hpaNumber];
}

final class OnlineOfflineContactsCallEvent extends CloudTelephonyEvent {
  final String selectedContactNumber;
  const OnlineOfflineContactsCallEvent({required this.selectedContactNumber});
  @override
  List<Object> get props => [selectedContactNumber];
}

final class OnlineCallStatusEvent extends CloudTelephonyEvent {
  final String callerId;
  const OnlineCallStatusEvent({required this.callerId});
  @override
  List<Object> get props => [callerId];
}

final class DecideOnlineCallForLinkedLoanEvent extends CloudTelephonyEvent {
  final List<ContactNumberEntity> contactNumberEntity;
  final String hpaNumber;
  const DecideOnlineCallForLinkedLoanEvent(
      {required this.contactNumberEntity, required this.hpaNumber});

  @override
  List<Object> get props => [contactNumberEntity, hpaNumber];
}
