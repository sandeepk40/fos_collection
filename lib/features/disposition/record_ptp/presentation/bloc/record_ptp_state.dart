part of "record_ptp_bloc.dart";

class RecordPtpDataState extends Equatable {
  RecordPtpDataState(
      {this.ptpMomState = RecordPtpStateStatus.initial,
      this.searchedHpaNumber = "",
      this.noRecordFound = false,
      this.modeOfContact = const [],
      this.selectModeOfContact,
      this.personContactedEntities = const [],
      this.selectPersonContactedEntity,
      this.dispositionEntities = const [],
      this.selectDispositionEntity,
      this.subDispositionEntities = const [],
      this.selectSubDispositionEntity,
      this.amount,
      this.date,
      this.time,
      this.addressEntities = const [],
      this.contactEntities = const [],
      this.comments,
      this.mentionText,
      this.haveYouSeenVehicleOptions = const [],
      this.selectedVehicleSeenOption,
      this.vehicleWithEntities = const [],
      this.selectVehicleWithEntity,
      this.selectedVehicleImages = const [],
      this.fieldError,
      this.isSubmitEnable = false,
      this.showMessage,
      this.showLoader,
      this.proofOfVisitEntities = const [],
      this.selectProofOfVisitEntity,
      this.selectedSeenInsuranceClaimOption,
      this.selectedSeenFIROption,
      this.selectedInsuranceClaimFormImages = const [],
      this.selectedProofOfImages = const [],
      this.selectedFIRImages = const [],
      this.recordPtpMomAlert,
      this.selectedDeathCertificateImages = const [],
      this.isRequestForSupervisorVisit,
      this.ptpDateList = const [],
      this.calenderDate,
      this.isSendPaymentLinkStatus,
      this.allocatedAccountEntity,
      this.selectedAddressIndex = -1,
      this.selectedPhoneIndex = -1,
      this.isModeOfContactEnable,
      this.isCollectPaymentStatus,
      this.contactAddressText = "",
      this.contactNumberText = "",
      this.collectPaymentScreenNavigation = false,
      this.stateCounter = 0});

  final RecordPtpStateStatus ptpMomState;
  final List<String> modeOfContact;
  final String? selectModeOfContact;
  final bool noRecordFound;
  final String searchedHpaNumber;
  final List<ConfigurationsDataCommonEntity> personContactedEntities;
  final ConfigurationsDataCommonEntity? selectPersonContactedEntity;
  final List<DispositionDataOfflineModelEntity> dispositionEntities;
  final DispositionDataOfflineModelEntity? selectDispositionEntity;
  final List<SubDispositionDataOfflineModelEntity> subDispositionEntities;
  final SubDispositionDataOfflineModelEntity? selectSubDispositionEntity;
  final double? amount;
  final DateTime? date;
  final String? calenderDate;
  final String? time;
  final List<AddressEntity> addressEntities;
  final List<ContactNumberEntity> contactEntities;
  final String? comments;
  final String? mentionText;
  final List<String>? haveYouSeenVehicleOptions;
  final String? selectedVehicleSeenOption;
  final String? selectedSeenInsuranceClaimOption;
  final String? selectedSeenFIROption;
  final List<ConfigurationsDataCommonEntity> vehicleWithEntities;
  final ConfigurationsDataCommonEntity? selectVehicleWithEntity;
  final List<ConfigurationsDataCommonEntity> proofOfVisitEntities;
  final ConfigurationsDataCommonEntity? selectProofOfVisitEntity;
  final List<XFile> selectedVehicleImages;
  final List<XFile> selectedInsuranceClaimFormImages;
  final List<XFile> selectedFIRImages;
  final List<XFile> selectedProofOfImages;
  final List<XFile> selectedDeathCertificateImages;
  final PtpMomFieldError? fieldError;
  final bool? showLoader;
  final bool isSubmitEnable;
  final String? showMessage;
  final RecordPtpAlert? recordPtpMomAlert;
  final bool? isRequestForSupervisorVisit;
  final List<DateTime>? ptpDateList;
  final bool? isSendPaymentLinkStatus;
  final AllocatedAccountEntity? allocatedAccountEntity;
  final int selectedAddressIndex;
  final int selectedPhoneIndex;
  final bool? isModeOfContactEnable;
  bool? isCollectPaymentStatus;
  final String? contactNumberText;
  final String? contactAddressText;
  final bool collectPaymentScreenNavigation;
  final int? stateCounter;

  RecordPtpDataState copyWith(
      {RecordPtpHpaSearchEntity? hpaNumberEntity,
      List<String>? modeOfContact,
      String? selectModeOfContact,
      List<ConfigurationsDataCommonEntity>? personContactedEntities,
      ConfigurationsDataCommonEntity? selectPersonContactedEntity,
      List<DispositionDataOfflineModelEntity>? dispositionEntities,
      DispositionDataOfflineModelEntity? selectDispositionEntity,
      List<SubDispositionDataOfflineModelEntity>? subDispositionEntities,
      SubDispositionDataOfflineModelEntity? selectSubDispositionEntity,
      double? amount,
      DateTime? date,
      String? calenderDate,
      String? time,
      List<AddressEntity>? addressEntities,
      AddressEntity? selectAddressEntity,
      List<ContactNumberEntity>? contactEntities,
      ContactNumberEntity? selectContactEntity,
      String? comments,
      String? mentionText,
      List<String>? haveYouSeenVehicleOptions,
      String? selectedVehicleSeenOption,
      String? selectedSeenInsuranceClaimOption,
      String? selectedSeenFIROption,
      List<ConfigurationsDataCommonEntity>? vehicleWithEntities,
      ConfigurationsDataCommonEntity? selectVehicleWithEntity,
      List<ConfigurationsDataCommonEntity>? proofOfVisitEntities,
      ConfigurationsDataCommonEntity? selectProofOfVisitEntity,
      List<XFile>? selectedVehicleImages,
      List<XFile>? selectedInsuranceClaimFormImages,
      List<XFile>? selectedFIRImages,
      List<XFile>? selectedProofOfImages,
      PtpMomFieldError? fieldError,
      bool? showLoader,
      bool? isSubmitEnable,
      String? showMessage,
      RecordPtpAlert? recordPtpMomAlert,
      bool? isRequestForSupervisorVisit,
      List<XFile>? selectedDeathCertificateImages,
      RecordPtpStateStatus? ptpMomState,
      List<DateTime>? ptpDateList,
      bool? noRecordFound,
      String? searchedHpaNumber,
      bool? isSendPaymentLinkStatus,
      AllocatedAccountDataEntity? allocatedAccountDataEntity,
      int? selectedAddressIndex,
      int? selectedPhoneIndex,
      bool? isModeOfContactEnable,
      bool? isCollectPaymentStatus,
      String? contactNumberText,
      String? contactAddressText,
      bool? collectPaymentScreenNavigation,
      int? stateCounter}) {
    return RecordPtpDataState(
        ptpMomState: ptpMomState ?? this.ptpMomState,
        modeOfContact: modeOfContact?.toList() ?? this.modeOfContact,
        selectModeOfContact: selectModeOfContact ?? this.selectModeOfContact,
        personContactedEntities:
            personContactedEntities?.map((e) => e.copyWith()).toList() ??
                this.personContactedEntities,
        selectPersonContactedEntity: selectPersonContactedEntity?.copyWith() ??
            this.selectPersonContactedEntity,
        dispositionEntities: dispositionEntities?.map((e) => e.copyWith()).toList() ??
            this.dispositionEntities,
        selectDispositionEntity:
            selectDispositionEntity?.copyWith() ?? this.selectDispositionEntity,
        subDispositionEntities:
            subDispositionEntities?.map((e) => e.copyWith()).toList() ??
                this.subDispositionEntities,
        selectSubDispositionEntity: selectSubDispositionEntity?.copyWith() ??
            this.selectSubDispositionEntity,
        amount: amount ?? this.amount,
        date: date ?? this.date,
        time: time ?? this.time,
        addressEntities: addressEntities?.map((e) => e.copyWith()).toList() ??
            this.addressEntities,
        contactEntities: contactEntities?.map((e) => e.copyWith()).toList() ??
            this.contactEntities,
        comments: comments ?? this.comments,
        mentionText: mentionText ?? this.mentionText,
        haveYouSeenVehicleOptions: haveYouSeenVehicleOptions?.toList() ??
            this.haveYouSeenVehicleOptions,
        selectedVehicleSeenOption:
            selectedVehicleSeenOption ?? this.selectedVehicleSeenOption,
        vehicleWithEntities: vehicleWithEntities?.map((e) => e.copyWith()).toList() ??
            this.vehicleWithEntities,
        selectVehicleWithEntity:
            selectVehicleWithEntity?.copyWith() ?? this.selectVehicleWithEntity,
        selectedVehicleImages:
            selectedVehicleImages?.toList() ?? this.selectedVehicleImages,
        fieldError: fieldError?.copyWith() ?? this.fieldError,
        isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
        showMessage: showMessage ?? this.showMessage,
        showLoader: showLoader ?? this.showLoader,
        proofOfVisitEntities:
            proofOfVisitEntities?.map((e) => e.copyWith()).toList() ??
                this.proofOfVisitEntities,
        selectProofOfVisitEntity: selectProofOfVisitEntity?.copyWith() ??
            this.selectProofOfVisitEntity,
        selectedSeenInsuranceClaimOption: selectedSeenInsuranceClaimOption ??
            this.selectedSeenInsuranceClaimOption,
        selectedSeenFIROption:
            selectedSeenFIROption ?? this.selectedSeenFIROption,
        selectedInsuranceClaimFormImages:
            selectedInsuranceClaimFormImages?.toList() ??
                this.selectedInsuranceClaimFormImages,
        selectedProofOfImages:
            selectedProofOfImages?.toList() ?? this.selectedProofOfImages,
        selectedFIRImages: selectedFIRImages?.toList() ?? this.selectedFIRImages,
        recordPtpMomAlert: recordPtpMomAlert?.copyWith() ?? null,
        // recordPtpMomAlert should not retain previous state
        selectedDeathCertificateImages: selectedDeathCertificateImages?.toList() ?? this.selectedDeathCertificateImages,
        isRequestForSupervisorVisit: isRequestForSupervisorVisit ?? this.isRequestForSupervisorVisit,
        ptpDateList: ptpDateList ?? this.ptpDateList,
        noRecordFound: noRecordFound ?? this.noRecordFound,
        searchedHpaNumber: searchedHpaNumber ?? this.searchedHpaNumber,
        calenderDate: calenderDate ?? this.calenderDate,
        isSendPaymentLinkStatus: isSendPaymentLinkStatus ?? this.isSendPaymentLinkStatus,
        allocatedAccountEntity: allocatedAccountEntity ?? this.allocatedAccountEntity,
        selectedAddressIndex: selectedAddressIndex ?? this.selectedAddressIndex,
        selectedPhoneIndex: selectedPhoneIndex ?? this.selectedPhoneIndex,
        isModeOfContactEnable: isModeOfContactEnable ?? this.isModeOfContactEnable,
        isCollectPaymentStatus: isCollectPaymentStatus ?? this.isCollectPaymentStatus,
        contactAddressText: contactAddressText ?? this.contactAddressText,
        contactNumberText: contactNumberText ?? this.contactNumberText,
        collectPaymentScreenNavigation: collectPaymentScreenNavigation ?? false,
        stateCounter: stateCounter ?? this.stateCounter);
  }

  @override
  List<Object?> get props => [
        ptpMomState,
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
        contactEntities,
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
        proofOfVisitEntities,
        selectProofOfVisitEntity,
        selectedSeenInsuranceClaimOption,
        selectedSeenFIROption,
        selectedInsuranceClaimFormImages,
        selectedFIRImages,
        showLoader,
        recordPtpMomAlert,
        selectedDeathCertificateImages,
        isRequestForSupervisorVisit,
        ptpDateList,
        noRecordFound,
        searchedHpaNumber,
        calenderDate,
        isSendPaymentLinkStatus,
        allocatedAccountEntity,
        isModeOfContactEnable,
        isCollectPaymentStatus,
        contactNumberText,
        contactAddressText,
        stateCounter,
      ];
}
