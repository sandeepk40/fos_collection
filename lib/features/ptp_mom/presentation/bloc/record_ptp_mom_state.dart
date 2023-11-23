part of 'record_ptp_mom_bloc.dart';

abstract class RecordPtpMomState extends Equatable {
  const RecordPtpMomState();
}

enum PtpMomState { intial, fieldUpdate, loading }

class PtpMomFieldChangeState extends RecordPtpMomState {
  PtpMomFieldChangeState copyWith({
    HpaNumberEntity? hpaNumberEntity,
    List<String>? modeOfContact,
    String? selectModeOfContact,
    List<PTPMOMCommonDataOfflineModelEntity>? personContactedEntities,
    PTPMOMCommonDataOfflineModelEntity? selectPersonContactedEntity,
    List<DispositionDataOfflineModelEntity>? dispositionEntities,
    DispositionDataOfflineModelEntity? selectDispositionEntity,
    List<SubDispositionDataOfflineModelEntity>? subDispositionEntities,
    SubDispositionDataOfflineModelEntity? selectSubDispositionEntity,
    double? amount,
    DateTime? date,
    String? time,
    List<ContactAddressEntity>? addressEntities,
    ContactAddressEntity? selectAddressEntity,
    List<ContactNumberEntity>? contactEntities,
    ContactNumberEntity? selectContactEntity,
    String? comments,
    String? mentionText,
    List<String>? haveYouSeenVehicleOptions,
    String? selectedVehicleSeenOption,
    String? selectedSeenInsuranceClaimOption,
    String? selectedSeenFIROption,
    List<PTPMOMCommonDataOfflineModelEntity>? vehicleWithEntities,
    PTPMOMCommonDataOfflineModelEntity? selectVehicleWithEntity,
    List<PTPMOMCommonDataOfflineModelEntity>? proofOfVisitEntities,
    PTPMOMCommonDataOfflineModelEntity? selectProofOfVisitEntity,
    List<XFile>? selectedVehicleImages,
    List<XFile>? selectedInsuranceClaimFormImages,
    List<XFile>? selectedFIRImages,
    List<XFile>? selectedProofOfImages,
    PtpMomFieldError? fieldError,
    bool? showLoader,
    bool? isSubmitEnable,
    String? showMessage,
    int? showMessageCounter,
    RecordPtpMomAlert? recordPtpMomAlert,
    bool? isRequestForSupervisorVisit,
    List<XFile>? selectedDeathCertificateImages,
    PtpMomState? ptpMomState
  }) {
    return PtpMomFieldChangeState(
      ptpMomState: ptpMomState ?? this.ptpMomState,
      hpaNumberEntity: hpaNumberEntity ?? this.hpaNumberEntity,
      modeOfContact: modeOfContact ?? this.modeOfContact,
      selectModeOfContact: selectModeOfContact ?? this.selectModeOfContact,
      personContactedEntities:
          personContactedEntities ?? this.personContactedEntities,
      selectPersonContactedEntity:
          selectPersonContactedEntity ?? this.selectPersonContactedEntity,
      dispositionEntities: dispositionEntities ?? this.dispositionEntities,
      selectDispositionEntity:
          selectDispositionEntity ?? this.selectDispositionEntity,
      subDispositionEntities:
          subDispositionEntities ?? this.subDispositionEntities,
      selectSubDispositionEntity:
          selectSubDispositionEntity ?? this.selectSubDispositionEntity,
      amount: amount ?? this.amount,
      date: date ?? this.date,
      time: time ?? this.time,
      addressEntities: addressEntities ?? this.addressEntities,
      selectAddressEntity: selectAddressEntity ?? this.selectAddressEntity,
      contactEntities: contactEntities ?? this.contactEntities,
      selectContactEntity: selectContactEntity ?? this.selectContactEntity,
      comments: comments ?? this.comments,
      mentionText: mentionText ?? this.mentionText,
      haveYouSeenVehicleOptions:
          haveYouSeenVehicleOptions ?? this.haveYouSeenVehicleOptions,
      selectedVehicleSeenOption:
          selectedVehicleSeenOption ?? this.selectedVehicleSeenOption,
      vehicleWithEntities: vehicleWithEntities ?? this.vehicleWithEntities,
      selectVehicleWithEntity:
          selectVehicleWithEntity ?? this.selectVehicleWithEntity,
      selectedVehicleImages:
          selectedVehicleImages ?? this.selectedVehicleImages,
      fieldError: fieldError ?? this.fieldError,
      isSubmitEnable: isSubmitEnable ?? this.isSubmitEnable,
      showMessage: showMessage ?? this.showMessage,
      showMessageCounter: showMessageCounter ?? this.showMessageCounter,
      showLoader: showLoader ?? this.showLoader,
      proofOfVisitEntities: proofOfVisitEntities ?? this.proofOfVisitEntities,
      selectProofOfVisitEntity:
          selectProofOfVisitEntity ?? this.selectProofOfVisitEntity,
      selectedSeenInsuranceClaimOption: selectedSeenInsuranceClaimOption ??
          this.selectedSeenInsuranceClaimOption,
      selectedSeenFIROption:
          selectedSeenFIROption ?? this.selectedSeenFIROption,
      selectedInsuranceClaimFormImages: selectedInsuranceClaimFormImages ??
          this.selectedInsuranceClaimFormImages,
      selectedProofOfImages:
          selectedProofOfImages ?? this.selectedProofOfImages,
      selectedFIRImages: selectedFIRImages ?? this.selectedFIRImages,
      recordPtpMomAlert: recordPtpMomAlert ?? this.recordPtpMomAlert,
      selectedDeathCertificateImages:
          selectedDeathCertificateImages ?? this.selectedDeathCertificateImages,
      isRequestForSupervisorVisit:
          isRequestForSupervisorVisit ?? this.isRequestForSupervisorVisit,
    );
  }

  final PtpMomState ptpMomState;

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
  final String? selectedSeenInsuranceClaimOption;
  final String? selectedSeenFIROption;

  final List<PTPMOMCommonDataOfflineModelEntity> vehicleWithEntities;
  final PTPMOMCommonDataOfflineModelEntity? selectVehicleWithEntity;

  final List<PTPMOMCommonDataOfflineModelEntity> proofOfVisitEntities;
  final PTPMOMCommonDataOfflineModelEntity? selectProofOfVisitEntity;

  final List<XFile> selectedVehicleImages;
  final List<XFile> selectedInsuranceClaimFormImages;
  final List<XFile> selectedFIRImages;
  final List<XFile> selectedProofOfImages;
  final List<XFile> selectedDeathCertificateImages;
  final PtpMomFieldError? fieldError;
  final bool? showLoader;
  final bool isSubmitEnable;
  final String? showMessage;
  final int showMessageCounter;
  final RecordPtpMomAlert? recordPtpMomAlert;
  final bool? isRequestForSupervisorVisit;

  PtpMomFieldChangeState(
      {this.ptpMomState = PtpMomState.intial,
      this.hpaNumberEntity,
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
      this.selectAddressEntity,
      this.contactEntities = const [],
      this.selectContactEntity,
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
      this.showMessageCounter = 0,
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
      this.isRequestForSupervisorVisit});

  @override
  List<Object?> get props => [
        ptpMomState,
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
        showMessageCounter,
        proofOfVisitEntities,
        selectProofOfVisitEntity,
        selectedSeenInsuranceClaimOption,
        selectedSeenFIROption,
        selectedInsuranceClaimFormImages,
        selectedFIRImages,
        showLoader,
        recordPtpMomAlert,
        selectedDeathCertificateImages,
        isRequestForSupervisorVisit
      ];
}

// class PtpMomShowSnackBarState extends RecordPtpMomState {
//   final String message;
//   const PtpMomShowSnackBarState(this.message);
//   @override
//   List<Object> get props => [message];
// }
