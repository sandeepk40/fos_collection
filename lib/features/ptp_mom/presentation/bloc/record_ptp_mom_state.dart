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
  final HpaNumberEntity? hpaNumberEntity;

  final List<String> modeOfContact;
  final String? selectModeOfContact;

  final List<PTPMOMCommonDataOfflineModelEntity> personContactedEntities;
  final PTPMOMCommonDataOfflineModelEntity? selectPersonContactedEntity;

  final List<DispositionDataOfflineModelEntity> dispositionEntities;
  final DispositionDataOfflineModelEntity? selectDispositionEntity;

  final List<SubDispositionDataOfflineModelEntity> subDispositionEntities;
  final SubDispositionDataOfflineModelEntity? selectSubDispositionEntity;

  final double? amount;
  final DateTime? date;
  final String? time;

  final List<ContactAddressEntity> addressEntities;
  final ContactAddressEntity? selectAddressEntity;

  final List<ContactNumberEntity> contactEntities;
  final ContactNumberEntity? selectContactEntity;

  final String? comments;
  final String? mentionText;

  final List<String>? haveYouSeenVehicleOptions;
  final String? selectedVehicleSeenOption;

  final List<PTPMOMCommonDataOfflineModelEntity> vehicleWithEntities;
  final PTPMOMCommonDataOfflineModelEntity? selectVehicleWithEntity;

  final List<PTPMOMCommonDataOfflineModelEntity> proofOfVisitEntities;
  final PTPMOMCommonDataOfflineModelEntity? selectProofOfVisitEntity;

  final List<XFile> selectedVehicleImages;
  final List<XFile> selectedProofOfImages;

  final bool? showLoader;
  final bool isSubmitEnable;
  final String? showMessage;
  final RecordPtpMomAlert? recordPtpMomAlert;

  PtpMomFieldChangeState({
    this.hpaNumberEntity,
    required this.modeOfContact,
    this.selectModeOfContact,
    required this.personContactedEntities,
    this.selectPersonContactedEntity,
    required this.dispositionEntities,
    this.selectDispositionEntity,
    required this.subDispositionEntities,
    this.selectSubDispositionEntity,
    this.amount,
    this.date,
    this.time,
    required this.addressEntities,
    this.selectAddressEntity,
    required this.contactEntities,
    this.selectContactEntity,
    this.comments,
    this.mentionText,
    required this.haveYouSeenVehicleOptions,
    this.selectedVehicleSeenOption,
    required this.vehicleWithEntities,
    this.selectVehicleWithEntity,
    required this.selectedVehicleImages,
    required this.proofOfVisitEntities,
    this.selectProofOfVisitEntity,
    required this.selectedProofOfImages,
    this.isSubmitEnable = false,
    this.showMessage,
    this.showLoader,
    this.recordPtpMomAlert,
  });

  @override
  List<Object?> get props => [
        hpaNumberEntity,
        modeOfContact,
        selectModeOfContact,
        personContactedEntities,
        selectPersonContactedEntity,
        dispositionEntities,
        selectDispositionEntity,
        amount,
        date,
        time,
        vehicleWithEntities,
        selectVehicleWithEntity,
        addressEntities,
        selectAddressEntity,
        contactEntities,
        selectContactEntity,
        comments,
        mentionText,
        haveYouSeenVehicleOptions,
        selectedVehicleSeenOption,
        subDispositionEntities,
        selectSubDispositionEntity,
        selectedVehicleImages,
        proofOfVisitEntities,
        selectProofOfVisitEntity,
        selectedProofOfImages,
        isSubmitEnable,
        showMessage,
        showLoader,
        recordPtpMomAlert,
      ];
}

// class PtpMomShowSnackBarState extends RecordPtpMomState {
//   final String message;
//   const PtpMomShowSnackBarState(this.message);
//   @override
//   List<Object> get props => [message];
// }
