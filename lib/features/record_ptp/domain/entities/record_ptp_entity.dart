import "package:equatable/equatable.dart";
import "package:image_picker/image_picker.dart";

import "record_ptp_hpa_search_entity.dart";
import "../../../allocated_accountsync/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";
import "../../../allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";

enum RecordPtpWhichForm {
  promiseToPayCall,
  promiseToPayWalkInBranchCall,
  followupCall,
  promiseToPayVisit,
  promiseToPayWalkInBranchVisit,
  followupVisit,
  customerNonContactableCall,
  customerNonContactableVisit,
  willNotPayCall,
  canNotPayCall,
  willNotPayVisit,
  canNotPayVisit,
}

class RecordPtpEntity with EquatableMixin {
  RecordPtpHpaSearchEntity? hpaNumberEntity;

  List<String> modeOfContact = [];
  String? selectModeOfContact;

  List<ConfigurationsDataCommonEntity> personContactedEntities = [];
  ConfigurationsDataCommonEntity? selectPersonContactedEntity;

  List<DispositionDataOfflineModelEntity> dispositionEntities = [];
  DispositionDataOfflineModelEntity? selectDispositionEntity;

  List<SubDispositionDataOfflineModelEntity> subDispositionEntities = [];
  SubDispositionDataOfflineModelEntity? selectSubDispositionEntity;

  double? amount;
  DateTime? date;
  String? time;

  List<ConfigurationsDataCommonEntity> vehicleWithEntities = [];
  ConfigurationsDataCommonEntity? selectVehicleWithEntity;

  List<ConfigurationsDataCommonEntity> proofOfVisitEntities = [];
  ConfigurationsDataCommonEntity? selectProofOfVisitEntity;

  List<ContactAddressEntity> addressEntities = [];
  ContactAddressEntity? selectAddressEntity;

  List<ContactNumberEntity> contactEntities = [];
  ContactNumberEntity? selectContactEntity;

  String? comments;
  String? mentionText;

  List<String> haveYouSeenVehicleOptions = [];
  String? selectedVehicleSeenOption;
  String? selectedHaveSeenFIROption;
  String? selectedInsuranceClaimFormOption;
  List<XFile> selectedVehicleImages = [];
  List<XFile> selectedInsuranceClaimFormImages = [];
  List<XFile> selectedProofOfImages = [];
  List<XFile> selectedFIRImages = [];
  List<XFile> selectedDeathCertificateImages = [];
  bool? isRequestForSupervisorVisit;

  @override
  List<Object?> get props => [
        hpaNumberEntity,
        modeOfContact,
        selectModeOfContact,
        personContactedEntities,
        selectPersonContactedEntity,
        dispositionEntities,
        selectDispositionEntity,
        subDispositionEntities,
        selectSubDispositionEntity,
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
        selectedVehicleImages,
        selectedProofOfImages,
        proofOfVisitEntities,
        selectProofOfVisitEntity,
        selectedInsuranceClaimFormOption,
        selectedInsuranceClaimFormImages,
        selectedHaveSeenFIROption,
        selectedFIRImages,
        isRequestForSupervisorVisit
      ];

  RecordPtpWhichForm? whichFormCase() {
    if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPromiseToPay) {
      return RecordPtpWhichForm.promiseToPayCall;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPromiseToPayBranch) {
      return RecordPtpWhichForm.promiseToPayWalkInBranchCall;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kFollowUp) {
      return RecordPtpWhichForm.followupCall;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPromiseToPay) {
      return RecordPtpWhichForm.promiseToPayVisit;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPromiseToPayBranch) {
      return RecordPtpWhichForm.promiseToPayWalkInBranchVisit;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kFollowUp) {
      return RecordPtpWhichForm.followupVisit;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCustomerNonContactble &&
        selectSubDispositionEntity != null) {
      return RecordPtpWhichForm.customerNonContactableCall;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCustomerNonContactble &&
        selectSubDispositionEntity != null) {
      return RecordPtpWhichForm.customerNonContactableVisit;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kWillNotPay &&
        selectSubDispositionEntity != null) {
      return RecordPtpWhichForm.willNotPayCall;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCanNotPay &&
        selectSubDispositionEntity != null) {
      return RecordPtpWhichForm.canNotPayCall;
    } else if (selectModeOfContact == kVisit &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kWillNotPay &&
        selectPersonContactedEntity != null &&
        selectSubDispositionEntity != null) {
      return RecordPtpWhichForm.willNotPayVisit;
    } else if (selectModeOfContact == kVisit &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCanNotPay &&
        selectPersonContactedEntity != null &&
        selectSubDispositionEntity != null) {
      return RecordPtpWhichForm.canNotPayVisit;
    }

    return null;
  }
}
