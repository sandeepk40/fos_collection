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
  insuranceClaimFormImages,
  deathCertificateImages,
  firImages,
  proofOfVisit,
  haveSeenInsuranceClaimForm,
  haveYouSeenFIR,
  proofIfImages,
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
  final String? selectHaveSeenInsuranceFormOption;
  final String? selectHaveYouSeenFIROption;
  final PTPMOMCommonDataOfflineModelEntity? selectVehicleEntity;
  final PTPMOMCommonDataOfflineModelEntity? selectProofOfVisitEntity;
  final List<XFile>? selectedVehicleImages;
  final List<XFile>? selectedInsuranceClaimFormImages;
  final List<XFile>? selectedProofOfImages;
  final List<XFile>? selectedFIRImages;
  final List<XFile>? selectedDeathCertificateImages;
  final bool? isSupervisorVisit;

  PtpMomFieldChangeEvent({
    this.selectField,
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
    this.selectHaveYouSeenFIROption,
    this.selectVehicleEntity,
    this.selectSubDispositionEntity,
    this.selectedVehicleImages,
    this.selectProofOfVisitEntity,
    this.selectHaveSeenInsuranceFormOption,
    this.selectedInsuranceClaimFormImages,
    this.selectedProofOfImages,
    this.selectedFIRImages,
    this.selectedDeathCertificateImages,
    this.isSupervisorVisit,
  });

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
        selectProofOfVisitEntity,
        selectHaveSeenInsuranceFormOption,
        selectedInsuranceClaimFormImages,
        selectedProofOfImages,
        selectProofOfVisitEntity,
        selectHaveYouSeenFIROption,
        selectedFIRImages,
        selectedDeathCertificateImages,
        isSupervisorVisit
      ];
}

class PtpMomSubmitFieldEvent extends RecordPtpMomEvent {
  @override
  List<Object?> get props => [];
}
