part of 'record_ptp_mom_bloc.dart';

abstract class RecordPtpMomState extends Equatable {
  const RecordPtpMomState();
}

class RecordPtpMomInitial extends RecordPtpMomState {
  @override
  List<Object> get props => [];
}

class RecordPtpAccountDetailsFailedState extends RecordPtpMomState {
  const RecordPtpAccountDetailsFailedState(this.errorMessage);

  final String errorMessage;

  @override
  List<Object> get props => [errorMessage];
}

class PtpMomFieldChangeState extends RecordPtpMomState {
  final AccountDetailsEntity? accountDetailsEntity;
  final bool isShowPersonContact;

  final List<AddressEntity> addresses;
  final AddressEntity? selectedAddress;

  final List<ContactNumberEntity> contacts;
  final ContactNumberEntity? selectedContact;

  const PtpMomFieldChangeState({
    this.isShowPersonContact = false,
    this.accountDetailsEntity,
    required this.addresses,
    this.selectedAddress,
    required this.contacts,
    this.selectedContact,
  });

  @override
  List<Object?> get props => [accountDetailsEntity, addresses, selectedAddress, contacts, selectedContact];
}
