part of 'record_ptp_mom_bloc.dart';

abstract class RecordPtpMomEvent extends Equatable {
  const RecordPtpMomEvent();
}

class PtpMomMasterDataEvent extends RecordPtpMomEvent {
  @override
  List<Object?> get props => [];
}

class OnSearchIconTapEvent extends RecordPtpMomEvent {
  final AccountDetailsRequestModel? accountDetailsRequestModel;

  const OnSearchIconTapEvent({this.accountDetailsRequestModel});

  @override
  List<Object?> get props => [accountDetailsRequestModel];
}

enum PtpMomFieldSelect {
  modeOfContact,
  personContacted,
  disposition,
  subDisposition,
  amount,
  date,
  time,
  address,
  contact,
  comments,
  haveYouSeen,
}

class PtpMomFieldChangeEvent extends RecordPtpMomEvent {
  final PtpMomFieldSelect? selectField;
  final String? selectModeOfContact;
  final PersonContactedDataOfflineModelEntity? selectPersonContactedEntity;
  final DispositionDataOfflineModelEntity? selectDispositionEntity;
  final double? amount;
  final DateTime? date;
  final String? time;
  final ContactAddressEntity? selectAddressEntity;
  final ContactNumberEntity? selectContactEntity;
  final String? comments;
  final String? selectHaveSeenOption;

  PtpMomFieldChangeEvent(
      {this.selectField,
      this.selectModeOfContact,
      this.selectPersonContactedEntity,
      this.selectDispositionEntity,
      this.amount,
      this.date,
      this.time,
      this.selectAddressEntity,
      this.selectContactEntity,
      this.comments,
      this.selectHaveSeenOption});

  @override
  List<Object?> get props => [
        selectField,
        selectModeOfContact,
        selectPersonContactedEntity,
        selectDispositionEntity,
        amount,
        date,
        time,
        selectAddressEntity,
        selectContactEntity,
        comments,
        selectHaveSeenOption,
      ];
}
