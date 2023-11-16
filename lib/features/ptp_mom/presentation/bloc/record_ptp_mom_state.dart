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
  final HpaNumberSearchEntity? accountDetailsEntity;

  final List<String> modeOfContact;
  final String? selectModeOfContact;

  final List<PersonContactedDataOfflineModelEntity> personContactedEntities;
  final PersonContactedDataOfflineModelEntity? selectPersonContactedEntity;

  final List<DispositionDataOfflineModelEntity> dispositionEntities;
  final DispositionDataOfflineModelEntity? selectDispositionEntity;

  final List<SubDispositionDataOfflineModelEntity> subDispositionEntities;
  final SubDispositionDataOfflineModelEntity? selectSubDispositionEntity;

  final double? amount;
  final DateTime? date;
  final String? time;

  final List<PersonContactedDataOfflineModelEntity> vehicleWithEntities;
  final PersonContactedDataOfflineModelEntity? selectVehicleWithEntity;

  final List<ContactAddressEntity> addressEntities;
  final ContactAddressEntity? selectAddressEntity;

  final List<ContactNumberEntity> contactEntities;
  final ContactNumberEntity? selectContactEntity;

  final String? comments;

  final String? amountError;
  final List<String>? haveYouSeenVehicleOptions;
  final String? selectedVehicleSeenOption;

  PtpMomFieldChangeState({
    this.accountDetailsEntity,
    required this.modeOfContact,
    this.selectModeOfContact,
    required this.personContactedEntities,
    this.selectPersonContactedEntity,
    required this.dispositionEntities,
    this.selectDispositionEntity,
    this.amount,
    this.date,
    this.time,
    required this.vehicleWithEntities,
    this.selectVehicleWithEntity,
    required this.addressEntities,
    this.selectAddressEntity,
    required this.contactEntities,
    this.selectContactEntity,
    this.comments,
    this.amountError,
    this.haveYouSeenVehicleOptions,
    this.selectedVehicleSeenOption,
    required this.subDispositionEntities,
    this.selectSubDispositionEntity,
  });

  @override
  List<Object?> get props => [
        accountDetailsEntity,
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
        amountError,
        haveYouSeenVehicleOptions,
        selectedVehicleSeenOption,
        subDispositionEntities,
        selectSubDispositionEntity
      ];
}
