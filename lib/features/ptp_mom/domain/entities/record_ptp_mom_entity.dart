import "package:equatable/equatable.dart";
import "package:fos_collection/features/ptp_mom/domain/entities/hpa_number_enity.dart";
import "package:image_picker/image_picker.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";
import "../../../allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";

enum PtpMomWhichForm {
  promiseToPayCall,
  promiseToPayWalkInBranchCall,
  followupCall,
  promiseToPayVisit,
  promiseToPayWalkInBranchVisit,
  followupVisit,
  customerNonContactableCall,
  customerNonContactableVisit,
  customerNonContactableWithVehicleVisit,
  customerNonContactableDoorLockedVisit,
  willNotPayCall,
  canNotPayCall,
  willNotPayVisit,
  canNotPayVisit,
}

class RecordPtpMomEntity with EquatableMixin {
  HpaNumberEntity? hpaNumberEntity;

  List<String> modeOfContact = [];
  String? selectModeOfContact;

  List<PTPMOMCommonDataOfflineModelEntity> personContactedEntities = [];
  PTPMOMCommonDataOfflineModelEntity? selectPersonContactedEntity;

  List<DispositionDataOfflineModelEntity> dispositionEntities = [];
  DispositionDataOfflineModelEntity? selectDispositionEntity;

  List<SubDispositionDataOfflineModelEntity> subDispositionEntities = [];
  SubDispositionDataOfflineModelEntity? selectSubDispositionEntity;

  double? amount;
  DateTime? date;
  String? time;

  List<PTPMOMCommonDataOfflineModelEntity> vehicleWithEntities = [];
  PTPMOMCommonDataOfflineModelEntity? selectVehicleWithEntity;

  List<PTPMOMCommonDataOfflineModelEntity> proofOfVisitEntities = [];
  PTPMOMCommonDataOfflineModelEntity? selectProofOfVisitEntity;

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

  PtpMomWhichForm? whichFormCase() {
    if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPromiseToPay) {
      return PtpMomWhichForm.promiseToPayCall;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPromiseToPayBranch) {
      return PtpMomWhichForm.promiseToPayWalkInBranchCall;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kFollowUp) {
      return PtpMomWhichForm.followupCall;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPromiseToPay) {
      return PtpMomWhichForm.promiseToPayVisit;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPromiseToPayBranch) {
      return PtpMomWhichForm.promiseToPayWalkInBranchVisit;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kFollowUp) {
      return PtpMomWhichForm.followupVisit;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCustomerNonContactble &&
        selectSubDispositionEntity != null) {
      return PtpMomWhichForm.customerNonContactableCall;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCustomerNonContactble &&
        selectSubDispositionEntity != null &&
        selectSubDispositionEntity!.name == kDoorLocked &&
        selectProofOfVisitEntity != null) {
      return PtpMomWhichForm.customerNonContactableDoorLockedVisit;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCustomerNonContactble &&
        selectSubDispositionEntity != null &&
        (selectSubDispositionEntity!.name == kCustomerShifted ||
            selectSubDispositionEntity!.name == kAddressNotFoundText ||
            selectSubDispositionEntity!.name ==
                kCustomerAndVehicleNotTraceable)) {
      return PtpMomWhichForm.customerNonContactableVisit;
    } else if (selectModeOfContact == kVisit &&
        selectPersonContactedEntity != null &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCustomerNonContactble &&
        selectSubDispositionEntity != null &&
        selectedVehicleSeenOption != null) {
      return PtpMomWhichForm.customerNonContactableVisit;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kWillNotPay &&
        selectSubDispositionEntity != null) {
      return PtpMomWhichForm.willNotPayCall;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCanNotPay &&
        selectSubDispositionEntity != null) {
      return PtpMomWhichForm.canNotPayCall;
    } else if (selectModeOfContact == kVisit &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kWillNotPay &&
        selectPersonContactedEntity != null &&
        selectSubDispositionEntity != null) {
      return PtpMomWhichForm.willNotPayVisit;
    } else if (selectModeOfContact == kVisit &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCanNotPay &&
        selectPersonContactedEntity != null &&
        selectSubDispositionEntity != null) {
      return PtpMomWhichForm.canNotPayVisit;
      return PtpMomWhichForm.customerNonContactableWithVehicleVisit;
    }

    return null;
  }
}
