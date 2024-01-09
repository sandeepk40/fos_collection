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
  final bool isAllocatedUser;
  const GetAllocatedAccountEvent({
    this.allocatedAccountDataEntity,
    this.hpaNumber,
    this.isSendPaymentLinkStatus,
    this.isCollectPaymentStatus,
    this.isAllocatedUser = true,
  });
  @override
  List<Object?> get props => [
        allocatedAccountDataEntity,
        hpaNumber,
        isSendPaymentLinkStatus,
        isCollectPaymentStatus,
        isAllocatedUser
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
  final int? selectedAddressIndex;
  final int? selectedContactNumberIndex;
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
    this.selectedAddressIndex,
    this.selectedContactNumberIndex,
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
        selectedAddressIndex,
        selectedContactNumberIndex,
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

class RecordPtpCollectPaymentProceedEvent extends RecordPtpEvent {
  @override
  List<Object?> get props => [];
}

class GetNetworkStatusEvent extends RecordPtpEvent {
  @override
  List<Object?> get props => [];
}
class CheckAllDeniedRestrictionEvent extends RecordPtpEvent {
  @override
  List<Object?> get props => [];
}
class HandleDateTimeEvent extends RecordPtpEvent {
  final List<RestrictionType>? restrictionType;
   HandleDateTimeEvent({this.restrictionType});
  @override
  List<Object?> get props => [restrictionType];
}
