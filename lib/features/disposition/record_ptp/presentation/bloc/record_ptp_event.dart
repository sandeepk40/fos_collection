part of "record_ptp_bloc.dart";

sealed class RecordPtpEvent extends Equatable {
  const RecordPtpEvent();
}

final class RecordPtpHpaSearchEvent extends RecordPtpEvent {
  final AccountDetailsRequestModel? accountDetailsRequestModel;

  const RecordPtpHpaSearchEvent({this.accountDetailsRequestModel});

  @override
  List<Object?> get props => [accountDetailsRequestModel];
}

final class GetAllocatedAccountEvent extends RecordPtpEvent {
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

final class RecordPtpFieldChangeEvent extends RecordPtpEvent {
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
  final List<XFile>? selectedVehicleInsuranceImages;
  final List<XFile>? selectedInsuranceClaimFormImages;
  final List<XFile>? selectedProofOfImages;
  final List<XFile>? selectedFIRImages;
  final List<XFile>? selectedDeathCertificateImages;
  final List<XFile>? selectedConsentLetterImages;
  final List<XFile>? selectedMedicalReportImages;
  final List<XFile>? selectedGovtLetterImages;
  final List<XFile>? selectedNotaryAgreementImages;
  final List<XFile>? selectedSurrenderLetterImages;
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
    this.selectedVehicleInsuranceImages,
    this.selectedProofOfImages,
    this.selectedFIRImages,
    this.selectedDeathCertificateImages,
    this.isSupervisorVisit,
    this.calenderDate,
    this.selectedAddressIndex,
    this.selectedContactNumberIndex,
    this.selectedConsentLetterImages,
    this.selectedMedicalReportImages,
    this.selectedGovtLetterImages,
    this.selectedNotaryAgreementImages,
    this.selectedSurrenderLetterImages,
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
        selectedVehicleInsuranceImages,
        selectedProofOfImages,
        selectProofOfVisitEntity,
        selectHaveYouSeenFIROption,
        selectedFIRImages,
        selectedDeathCertificateImages,
        isSupervisorVisit,
        calenderDate,
        selectedAddressIndex,
        selectedContactNumberIndex,
        selectedConsentLetterImages,
        selectedGovtLetterImages,
        selectedMedicalReportImages,
        selectedNotaryAgreementImages,
        selectedSurrenderLetterImages
      ];
}

final class UpdateAddContactAddressEvent extends RecordPtpEvent {
  final bool isAllocatedUser;

  UpdateAddContactAddressEvent({required this.isAllocatedUser});

  @override
  List<Object?> get props => [isAllocatedUser];
}

final class RecordPtpFieldSubmitEvent extends RecordPtpEvent {
  final String? hpaNumber;
  const RecordPtpFieldSubmitEvent({
    this.hpaNumber,
  });
  @override
  List<Object?> get props => [hpaNumber];
}

final class RecordPtpFieldSkipEvent extends RecordPtpEvent {
  @override
  List<Object?> get props => [];
}

final class RecordPtpFieldConfirmEvent extends RecordPtpEvent {
  @override
  List<Object?> get props => [];
}

final class RecordPtpCollectPaymentProceedEvent extends RecordPtpEvent {
  @override
  List<Object?> get props => [];
}
