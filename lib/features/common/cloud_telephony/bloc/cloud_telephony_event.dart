part of "cloud_telephony_bloc.dart";

abstract class CloudTelephonyEvent extends Equatable {
  const CloudTelephonyEvent();

  @override
  List<Object> get props => [];
}

class DecideOnlineCallEvent extends CloudTelephonyEvent {
  final List<ContactNumberEntity> contactNumberEntity;
  final String hpaNumber;
  const DecideOnlineCallEvent(
      {required this.contactNumberEntity, required this.hpaNumber});

  @override
  List<Object> get props => [contactNumberEntity, hpaNumber];
}

class OnlineOfflineContactsCallEvent extends CloudTelephonyEvent {
  final String selectedContactNumber;
  const OnlineOfflineContactsCallEvent({required this.selectedContactNumber});
  @override
  List<Object> get props => [selectedContactNumber];
}

class OnlineCallStatusEvent extends CloudTelephonyEvent {
  final String callerId;
  const OnlineCallStatusEvent({required this.callerId});
  @override
  List<Object> get props => [callerId];
}

class DecideOnlineCallForLinkedLoanEvent extends CloudTelephonyEvent {
  final List<ContactNumberEntity> contactNumberEntity;
  final String hpaNumber;
  const DecideOnlineCallForLinkedLoanEvent(
      {required this.contactNumberEntity, required this.hpaNumber});

  @override
  List<Object> get props => [contactNumberEntity, hpaNumber];
}
