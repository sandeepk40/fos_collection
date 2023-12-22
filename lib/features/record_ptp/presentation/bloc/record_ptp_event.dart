part of "record_ptp_bloc.dart";

abstract class RecordPtpEvent extends Equatable {
  const RecordPtpEvent();
}

class RecordPtpMasterDataEvent extends RecordPtpEvent {
  @override
  List<Object?> get props => [];
}

class RecordPtpHpaSearchEvent extends RecordPtpEvent {
  final AccountDetailsRequestModel? accountDetailsRequestModel;

  const RecordPtpHpaSearchEvent({this.accountDetailsRequestModel});

  @override
  List<Object?> get props => [accountDetailsRequestModel];
}

class GetAllocatedAccountEvent extends RecordPtpEvent {
  final AllocatedAccountDataEntity? allocatedAccountDataEntity;
  final bool? isSendPaymentLinkStatus;
  final bool? isCollectPaymentStatus;
  final String? hpaNumber;
  const GetAllocatedAccountEvent(
      {this.allocatedAccountDataEntity,
      this.hpaNumber,
      this.isSendPaymentLinkStatus,
      this.isCollectPaymentStatus});
  @override
  List<Object?> get props => [
        allocatedAccountDataEntity,
        hpaNumber,
        isSendPaymentLinkStatus,
        isCollectPaymentStatus
      ];
}

class RecordPtpFieldChangeEvent extends RecordPtpEvent {
  final RecordPtpFieldSelect? selectField;
  final String? selectModeOfContact;
  final ConfigurationsDataCommonEntity? selectPersonContactedEntity;
  final DispositionDataOfflineModelEntity? selectDispositionEntity;
  final SubDispositionDataOfflineModelEntity? selectSubDispositionEntity;
  final double? amount;
  final DateTime? date;
  final String? calenderDate;
  final String? time;
  final AddressEntity? selectAddressEntity;
  final ContactNumberEntity? selectContactEntity;
  final String? comments;
  final String? mentionText;
  final String? selectHaveSeenOption;
  final String? selectHaveSeenInsuranceFormOption;
  final String? selectHaveYouSeenFIROption;
  final ConfigurationsDataCommonEntity? selectVehicleEntity;
  final ConfigurationsDataCommonEntity? selectProofOfVisitEntity;
  final List<XFile>? selectedVehicleImages;
  final List<XFile>? selectedInsuranceClaimFormImages;
  final List<XFile>? selectedProofOfImages;
  final List<XFile>? selectedFIRImages;
  final List<XFile>? selectedDeathCertificateImages;
  final bool? isSupervisorVisit;

  RecordPtpFieldChangeEvent({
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
    this.calenderDate,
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
        isSupervisorVisit,
        calenderDate,
      ];
}

class RecordPtpFieldSubmitEvent extends RecordPtpEvent {
  @override
  List<Object?> get props => [];
}

class RecordPtpGetLocationDetailsEvent extends RecordPtpEvent {
  @override
  List<Object?> get props => [];
}
