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
  bool? showLoader;

  final List<PersonContactedDataOfflineModelEntity> personContactedEntities;
  final PersonContactedDataOfflineModelEntity? selectPersonContactedEntity;

  final List<DispositionDataOfflineModelEntity> dispositionEntities;
  final DispositionDataOfflineModelEntity? selectDispositionEntity;

  final List<SubDispositionDataOfflineModelEntity> subDispositionEntities;
  final SubDispositionDataOfflineModelEntity? selectSubDispositionEntity;

  final double? amount;
  final DateTime? date;
  final String? time;
  final bool isSearchCompletedHpaNumber = false;

  final List<ContactAddressEntity> addressEntities;
  final ContactAddressEntity? selectAddressEntity;

  final List<ContactNumberEntity> contactEntities;
  final ContactNumberEntity? selectContactEntity;

  final String? comments;

  final List<String>? haveYouSeenVehicleOptions;
  final String? selectedVehicleSeenOption;

  final List<PersonContactedDataOfflineModelEntity> vehicleWithEntities;
  final PersonContactedDataOfflineModelEntity? selectVehicleWithEntity;

  final List<XFile> selectedVehicleImages;

  final PtpMomFieldError? fieldError;
  final bool isSubmitEnable;

  final String? showMessage;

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
    this.haveYouSeenVehicleOptions,
    this.selectedVehicleSeenOption,
    required this.vehicleWithEntities,
    this.selectVehicleWithEntity,
    required this.selectedVehicleImages,
    this.fieldError,
    this.isSubmitEnable = false,
    this.showMessage,
    this.showLoader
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
        haveYouSeenVehicleOptions,
        selectedVehicleSeenOption,
        subDispositionEntities,
        selectSubDispositionEntity,
        selectedVehicleImages,
        fieldError,
        isSubmitEnable,
        showMessage,
      ];
}

// class PtpMomShowSnackBarState extends RecordPtpMomState {
//   final String message;
//   const PtpMomShowSnackBarState(this.message);
//   @override
//   List<Object> get props => [message];
// }
