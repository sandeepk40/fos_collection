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
  vehicleWith,
  vehicleImages,
  proofIfImages,
  proofOfVisit,
  mentionText,
  supervisorVisit
}

class PtpMomFieldChangeEvent extends RecordPtpMomEvent {
  final PtpMomFieldSelect? selectField;
  final String? selectModeOfContact;
  final PTPMOMCommonDataOfflineModelEntity? selectPersonContactedEntity;
  final DispositionDataOfflineModelEntity? selectDispositionEntity;
  final SubDispositionDataOfflineModelEntity? selectSubDispositionEntity;
  final double? amount;
  final DateTime? date;
  final String? time;
  final ContactAddressEntity? selectAddressEntity;
  final ContactNumberEntity? selectContactEntity;
  final String? comments;
  final String? mentionText;
  final String? selectHaveSeenOption;
  final PTPMOMCommonDataOfflineModelEntity? selectVehicleEntity;
  final PTPMOMCommonDataOfflineModelEntity? selectProofOfVisitEntity;
  final List<XFile>? selectedVehicleImages;
  final List<XFile>? selectedProofOfImages;
  final bool? isSupervisorVisit;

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
      this.mentionText,
      this.selectHaveSeenOption,
      this.selectVehicleEntity,
      this.selectSubDispositionEntity,
      this.selectedVehicleImages,
      this.selectedProofOfImages,
      this.selectProofOfVisitEntity,
      this.isSupervisorVisit});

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
        mentionText,
        selectHaveSeenOption,
        selectVehicleEntity,
        selectSubDispositionEntity,
        selectedVehicleImages,
        selectedProofOfImages,
        selectProofOfVisitEntity,
        isSupervisorVisit
      ];
}

class PtpMomSubmitFieldEvent extends RecordPtpMomEvent {
  @override
  List<Object?> get props => [];
}
