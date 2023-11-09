part of 'record_ptp_mom_bloc.dart';

abstract class RecordPtpMomEvent extends Equatable {
  const RecordPtpMomEvent();
}

class OnSearchIconTapEvent extends RecordPtpMomEvent {
  final AccountDetailsRequestModel? accountDetailsRequestModel;

  const OnSearchIconTapEvent({this.accountDetailsRequestModel});

  @override
  List<Object?> get props => [accountDetailsRequestModel];
}

enum PtpMomFieldSelect { address, contact }

class PtpMomFieldChangeEvent extends RecordPtpMomEvent {
  final PtpMomFieldSelect? selectField;
  final AddressEntity? addressEntity;
  final ContactNumberEntity? contactEntity;

  PtpMomFieldChangeEvent({
    this.selectField,
    this.addressEntity,
    this.contactEntity
  });

  @override
  List<Object?> get props => [selectField, addressEntity, contactEntity];
}
