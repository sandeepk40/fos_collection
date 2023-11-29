import "dart:convert";

import "package:equatable/equatable.dart";
import "record_ptp_enums.dart";
import "package:flutter/cupertino.dart";
import "package:image_picker/image_picker.dart";

import "../../../../core/utils/common_utils.dart";
import "../../../../core/utils/date_time_helper.dart";
import "../../data/model/record_ptp_req_model.dart";
import "record_ptp_hpa_search_entity.dart";
import "../../../allocated_accountsync/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../../account_details/domain/entities/contact_number_entity.dart";
import "../../../allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";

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

  RecordPtpRequestModel? apiPayload() {
    RecordPtpWhichForm? whichCase = whichFormCase();
    RecordPtpRequestModel recordPtpMomRequestModel = RecordPtpRequestModel(
      hpaNo: hpaNumberEntity?.hpaNumber ?? "",
      contactMode: selectModeOfContact.toString(),
      disposition: selectDispositionEntity?.name ?? "",
      actionCode: selectDispositionEntity?.actionCode ?? "",
      customerEmail: hpaNumberEntity?.customerEmail ?? "",
      clusterId: hpaNumberEntity?.clusterId ?? "",
      customerName: hpaNumberEntity?.customerName ?? "",
    );
    switch (whichCase) {
      case RecordPtpWhichForm.promiseToPayCall:
        recordPtpMomRequestModel.ptpAmount = amount?.toInt();
        recordPtpMomRequestModel.ptpDate =
            DateTimeHelper.changeDateFormatRecordPtp(date);
        recordPtpMomRequestModel.time = time;
        recordPtpMomRequestModel.address =
            selectAddressEntity?.address().toString();
        recordPtpMomRequestModel.comments = comments ?? "";
        break;
      case RecordPtpWhichForm.promiseToPayWalkInBranchCall:
        recordPtpMomRequestModel.ptpAmount = amount?.toInt();
        recordPtpMomRequestModel.ptpDate =
            DateTimeHelper.changeDateFormatRecordPtp(date);
        recordPtpMomRequestModel.comments = comments ?? "";
        break;
      case RecordPtpWhichForm.followupCall:
        recordPtpMomRequestModel.followUpDate =
            DateTimeHelper.changeDateFormatRecordPtp(date);
        recordPtpMomRequestModel.comments = comments ?? "";
        recordPtpMomRequestModel.contactNo = selectContactEntity?.phoneNumber;
        break;
      case RecordPtpWhichForm.promiseToPayVisit:
        recordPtpMomRequestModel.personContacted =
            selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.ptpAmount = amount?.toInt();
        recordPtpMomRequestModel.ptpDate =
            DateTimeHelper.changeDateFormatRecordPtp(date);
        recordPtpMomRequestModel.time = time;
        recordPtpMomRequestModel.address =
            selectAddressEntity?.address().toString();
        recordPtpMomRequestModel.comments = comments ?? "";
        recordPtpMomRequestModel.isVehicleSeen =
            selectedVehicleSeenOption == kYes ? true : false;
        recordPtpMomRequestModel.vehicleIsWith =
            selectVehicleWithEntity?.name ?? "";
        recordPtpMomRequestModel.vehicleImage =
            CommonUtils.convertImagesToBase64(selectedVehicleImages);
        break;
      case RecordPtpWhichForm.promiseToPayWalkInBranchVisit:
        recordPtpMomRequestModel.personContacted =
            selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.ptpAmount = amount?.toInt();
        recordPtpMomRequestModel.ptpDate =
            DateTimeHelper.changeDateFormatRecordPtp(date);
        recordPtpMomRequestModel.comments = comments ?? "";
        recordPtpMomRequestModel.isVehicleSeen =
            selectedVehicleSeenOption == kYes ? true : false;
        recordPtpMomRequestModel.vehicleIsWith =
            selectVehicleWithEntity?.name ?? "";
        recordPtpMomRequestModel.vehicleImage =
            CommonUtils.convertImagesToBase64(selectedVehicleImages);
        break;
      case RecordPtpWhichForm.followupVisit:
        recordPtpMomRequestModel.personContacted =
            selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.address =
            selectAddressEntity?.address().toString();
        recordPtpMomRequestModel.followUpDate =
            DateTimeHelper.changeDateFormatRecordPtp(date);
        recordPtpMomRequestModel.comments = comments ?? "";
        recordPtpMomRequestModel.isVehicleSeen =
            selectedVehicleSeenOption == kYes ? true : false;
        recordPtpMomRequestModel.vehicleIsWith =
            selectVehicleWithEntity?.name ?? "";
        recordPtpMomRequestModel.vehicleImage =
            CommonUtils.convertImagesToBase64(selectedVehicleImages);
        break;
      case RecordPtpWhichForm.willNotPayCall:
        recordPtpMomRequestModel.subDisposition =
            selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.actionCode =
            selectSubDispositionEntity?.actionCode ?? "";
        recordPtpMomRequestModel.comments = comments ?? "";
        break;
      case RecordPtpWhichForm.willNotPayVisit:
        recordPtpMomRequestModel.subDisposition =
            selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.actionCode =
            selectSubDispositionEntity?.actionCode ?? "";
        recordPtpMomRequestModel.personContacted =
            selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.comments = comments ?? "";
        recordPtpMomRequestModel.isVehicleSeen =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectSubDispositionEntity?.name == kInsuranceClaimPending) {
          // selectedInsuranceClaimFormOption == kYes ? true : false;
          if (selectedInsuranceClaimFormOption == kYes &&
              selectedInsuranceClaimFormImages.isNotEmpty) {
            recordPtpMomRequestModel.insuranceClaimFormImage =
                CommonUtils.convertImagesToBase64(
                    selectedInsuranceClaimFormImages);
          }
        }
        if (selectSubDispositionEntity?.name == kVehicleTheftStolen) {
          // selectedHaveSeenFIROption == kYes ? true : false;
          if (selectedHaveSeenFIROption == kYes &&
              selectedFIRImages.isNotEmpty) {
            recordPtpMomRequestModel.fir =
                CommonUtils.convertImagesToBase64(selectedFIRImages);
          }
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          recordPtpMomRequestModel.vehicleImage =
              CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        recordPtpMomRequestModel.vehicleIsWith =
            selectVehicleWithEntity?.name ?? "";

        break;
      case RecordPtpWhichForm.canNotPayVisit:
        recordPtpMomRequestModel.subDisposition =
            selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.actionCode =
            selectSubDispositionEntity?.actionCode ?? "";
        recordPtpMomRequestModel.personContacted =
            selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.comments = comments ?? "";
        recordPtpMomRequestModel.isVehicleSeen =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectSubDispositionEntity?.name == kInsuranceClaimPending) {
          // selectedInsuranceClaimFormOption == kYes ? true : false;
          if (selectedInsuranceClaimFormOption == kYes &&
              selectedInsuranceClaimFormImages.isNotEmpty) {
            recordPtpMomRequestModel.insuranceClaimFormImage =
                CommonUtils.convertImagesToBase64(
                    selectedInsuranceClaimFormImages);
          }
        }
        if (selectSubDispositionEntity?.name == kVehicleTheftStolen) {
          // selectedHaveSeenFIROption == kYes ? true : false;
          if (selectedHaveSeenFIROption == kYes &&
              selectedFIRImages.isNotEmpty) {
            recordPtpMomRequestModel.fir =
                CommonUtils.convertImagesToBase64(selectedFIRImages);
          }
        }
        if (selectedVehicleSeenOption == kYes) {
          recordPtpMomRequestModel.vehicleImage =
              CommonUtils.convertImagesToBase64(selectedVehicleImages);
          recordPtpMomRequestModel.vehicleIsWith =
              selectVehicleWithEntity?.name ?? "";
        }
        if (selectSubDispositionEntity?.name == kCustomerExpired) {
          if (selectedDeathCertificateImages.isNotEmpty) {
            recordPtpMomRequestModel.deathCertificateImage =
                CommonUtils.convertImagesToBase64(
                    selectedDeathCertificateImages);
          }
        }
        break;
      case RecordPtpWhichForm.canNotPayCall:
        recordPtpMomRequestModel.subDisposition =
            selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.actionCode =
            selectSubDispositionEntity?.actionCode ?? "";
        recordPtpMomRequestModel.comments = comments ?? "";
        if (selectSubDispositionEntity?.name == kCustomerExpired) {
          if (selectedDeathCertificateImages.isNotEmpty) {
            recordPtpMomRequestModel.deathCertificateImage =
                CommonUtils.convertImagesToBase64(
                    selectedDeathCertificateImages);
          }
        }
        break;
      case RecordPtpWhichForm.customerNonContactableCall:
        recordPtpMomRequestModel.subDisposition =
            selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.actionCode =
            selectSubDispositionEntity?.actionCode ?? "";
        recordPtpMomRequestModel.contactNo = selectContactEntity?.phoneNumber;
        recordPtpMomRequestModel.comments = comments ?? "";
        break;
      case RecordPtpWhichForm.customerNonContactableVisit:
        recordPtpMomRequestModel.personContacted =
            selectPersonContactedEntity?.name ?? "";
        recordPtpMomRequestModel.subDisposition =
            selectSubDispositionEntity?.name ?? "";
        recordPtpMomRequestModel.actionCode =
            selectSubDispositionEntity?.actionCode ?? "";
        recordPtpMomRequestModel.address =
            selectAddressEntity?.address().toString();
        recordPtpMomRequestModel.comments = comments ?? "";
        if (selectSubDispositionEntity?.name == kDoorLocked) {
          recordPtpMomRequestModel.visitTypeProof =
              selectProofOfVisitEntity?.name ?? "";
          if (selectProofOfVisitEntity?.name == kOther) {
            recordPtpMomRequestModel.mentionText = mentionText ?? "";
          }
          recordPtpMomRequestModel.imageProof =
              CommonUtils.convertImagesToBase64(selectedProofOfImages);
          recordPtpMomRequestModel.isVehicleSeen =
              selectedVehicleSeenOption == kYes ? true : false;
          if (selectedVehicleSeenOption == kYes) {
            recordPtpMomRequestModel.vehicleIsWith =
                selectVehicleWithEntity?.name ?? "";
            recordPtpMomRequestModel.vehicleImage =
                CommonUtils.convertImagesToBase64(selectedVehicleImages);
          }
        }
        if (selectSubDispositionEntity?.name == kCustomerNotAvailableAddress ||
            selectSubDispositionEntity?.name == kCustomerOutOFStation ||
            selectSubDispositionEntity?.name ==
                kCustomerNotTrackableAndVehicleTraceable) {
          recordPtpMomRequestModel.isVehicleSeen =
              selectedVehicleSeenOption == kYes ? true : false;
          if (selectedVehicleSeenOption == kYes) {
            recordPtpMomRequestModel.vehicleIsWith =
                selectVehicleWithEntity?.name ?? "";
            recordPtpMomRequestModel.vehicleImage =
                CommonUtils.convertImagesToBase64(selectedVehicleImages);
          }
        }
        //TODO: Need to add Request for Supervisor Value
        break;
      default:
        break;
    }
    debugPrint(jsonEncode(recordPtpMomRequestModel.toJson()));
    return recordPtpMomRequestModel;
  }
}
