import "dart:convert";
import "dart:ffi";

import "package:equatable/equatable.dart";
import "../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../hpa_search/domain/entities/hpa_search_entity.dart";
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
import '../../../../core/entity/contact_number_entity.dart';
import "../../../allocated_accountsync/domain/entities/ptp_mom_master_data_offline_entity.dart";

class RecordPtpEntity with EquatableMixin {
  RecordPtpHpaSearchEntity? hpaNumberEntity;
  AllocatedAccountEntity? allocatedAccountEntity;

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
  String? calenderDate;
  String? time;

  List<ConfigurationsDataCommonEntity> vehicleWithEntities = [];
  ConfigurationsDataCommonEntity? selectVehicleWithEntity;

  List<ConfigurationsDataCommonEntity> proofOfVisitEntities = [];
  ConfigurationsDataCommonEntity? selectProofOfVisitEntity;

  List<AddressEntity> addressEntities = [];
  AddressEntity? selectAddressEntity;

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
  double? longitude;
  double? latitude;
  bool? isSendPaymentLinkStatus;
  bool? isCollectPaymentStatus;
  bool? isModeOfContactEnable;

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
        isRequestForSupervisorVisit,
        calenderDate,
        latitude,
        longitude,
        isSendPaymentLinkStatus,
        isCollectPaymentStatus,
        isModeOfContactEnable,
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
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPaymentDoneByCustomer &&
        selectSubDispositionEntity != null) {
      return RecordPtpWhichForm.paymentDoneByCustomerCall;
    } else if (selectModeOfContact == kVisit &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kPaymentDoneByCustomer &&
        selectPersonContactedEntity != null &&
        selectSubDispositionEntity != null) {
      return RecordPtpWhichForm.paymentDoneByCustomerVisit;
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kSendPaymentLink &&
        selectSubDispositionEntity != null) {
      return RecordPtpWhichForm.sendPaymentLinkCall;
    } else if (selectModeOfContact == kVisit &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kSendPaymentLink &&
        selectPersonContactedEntity != null &&
        selectSubDispositionEntity != null) {
      return RecordPtpWhichForm.sendPaymentLinkVisit;
    } else if (selectModeOfContact == kVisit &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCollectPayment &&
        selectPersonContactedEntity != null &&
        selectSubDispositionEntity != null) {
      return RecordPtpWhichForm.collectPaymentVisit;
    }

    return null;
  }

  Map<String, dynamic> toJson() {
    RecordPtpWhichForm? whichCase = whichFormCase();
    Map<String, dynamic> data = {
      "hpaNo": hpaNumberEntity?.hpaNumber ?? "",
      "contactMode": selectModeOfContact.toString(),
      "disposition": selectDispositionEntity?.name ?? "",
      "actionCode": selectDispositionEntity?.actionCode ?? "",
      "customerEmail": hpaNumberEntity?.customerEmail?.trim() ?? "",
      "clusterId": hpaNumberEntity?.clusterId?.trim() ?? "",
      "customerName": hpaNumberEntity?.customerName?.trim() ?? "",
    };
    if (selectModeOfContact == kVisit) {
      data["longitude"] = longitude.toString();
      data["latitude"] = latitude.toString();
    }
    switch (whichCase) {
      case RecordPtpWhichForm.promiseToPayCall:
        data["ptpAmount"] = amount?.toDouble();
        data["ptpDate"] = DateTimeHelper.changeDateFormatRecordPtp(date);
        data["time"] = time;
        data["address"] = selectAddressEntity?.address().toString();
        data["comments"] = comments ?? "";
        break;
      case RecordPtpWhichForm.promiseToPayWalkInBranchCall:
        data["ptpAmount"] = amount?.toDouble();
        data["ptpDate"] = DateTimeHelper.changeDateFormatRecordPtp(date);
        data["comments"] = comments ?? "";
        break;
      case RecordPtpWhichForm.followupCall:
        if (hpaNumberEntity?.lineOfBusiness == kBFE) {
          data["followUpDate"] = calenderDate?.replaceAll('/', '-');
        } else {
          data["followUpDate"] = DateTimeHelper.changeDateFormatRecordPtp(date);
        }
        data["comments"] = comments ?? "";
        data["contactNo"] = selectContactEntity?.phoneNumber;
        break;
      case RecordPtpWhichForm.promiseToPayVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["ptpAmount"] = amount?.toDouble();
        data["ptpDate"] = DateTimeHelper.changeDateFormatRecordPtp(date);
        data["time"] = time;
        data["address"] = selectAddressEntity?.address().toString();
        data["comments"] = comments ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data["vehicleImage"] =
              CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        break;
      case RecordPtpWhichForm.promiseToPayWalkInBranchVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["ptpAmount"] = amount?.toDouble();
        data["ptpDate"] = DateTimeHelper.changeDateFormatRecordPtp(date);
        data["comments"] = comments ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data["vehicleImage"] =
              CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        break;
      case RecordPtpWhichForm.followupVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["address"] = selectAddressEntity?.address().toString();
        if (hpaNumberEntity?.lineOfBusiness == kBFE) {
          data["followUpDate"] = calenderDate?.replaceAll('/', '-');
        } else {
          data["followUpDate"] = DateTimeHelper.changeDateFormatRecordPtp(date);
        }
        data["comments"] = comments ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data["vehicleImage"] =
              CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        break;
      case RecordPtpWhichForm.willNotPayCall:
        data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
        data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
        data["comments"] = comments ?? "";
        break;
      case RecordPtpWhichForm.willNotPayVisit:
        data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
        data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["comments"] = comments ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        data["isInsuranceClaimSeen"] =
            selectedInsuranceClaimFormOption == kYes ? true : false;
        data["isFIRSeen"] = selectedHaveSeenFIROption == kYes ? true : false;
        if (selectSubDispositionEntity?.name == kInsuranceClaimPending) {
          if (selectedInsuranceClaimFormOption == kYes &&
              selectedInsuranceClaimFormImages.isNotEmpty) {
            data["insuranceClaimFormImage"] = CommonUtils.convertImagesToBase64(
                selectedInsuranceClaimFormImages);
          }
        }
        if (selectSubDispositionEntity?.name == kVehicleTheftStolen) {
          if (selectedHaveSeenFIROption == kYes &&
              selectedFIRImages.isNotEmpty) {
            data["fir"] = CommonUtils.convertImagesToBase64(selectedFIRImages);
          }
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data["vehicleImage"] =
              CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
        }
        break;
      case RecordPtpWhichForm.canNotPayCall:
        data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
        data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
        data["comments"] = comments ?? "";
        if (selectSubDispositionEntity?.name == kCustomerExpired) {
          if (selectedDeathCertificateImages.isNotEmpty) {
            data["deathCertificateImage"] = CommonUtils.convertImagesToBase64(
                selectedDeathCertificateImages);
          }
        }
        break;
      case RecordPtpWhichForm.canNotPayVisit:
        data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
        data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["comments"] = comments ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        data["isInsuranceClaimSeen"] =
            selectedInsuranceClaimFormOption == kYes ? true : false;
        data["isFIRSeen"] = selectedHaveSeenFIROption == kYes ? true : false;
        if (selectSubDispositionEntity?.name == kInsuranceClaimPending) {
          if (selectedInsuranceClaimFormOption == kYes &&
              selectedInsuranceClaimFormImages.isNotEmpty) {
            data["insuranceClaimFormImage"] = CommonUtils.convertImagesToBase64(
                selectedInsuranceClaimFormImages);
          }
        }
        if (selectSubDispositionEntity?.name == kVehicleTheftStolen) {
          if (selectedHaveSeenFIROption == kYes &&
              selectedFIRImages.isNotEmpty) {
            data["fir"] = CommonUtils.convertImagesToBase64(selectedFIRImages);
          }
        }
        if (selectSubDispositionEntity?.name == kCustomerExpired) {
          if (selectedDeathCertificateImages.isNotEmpty) {
            data["deathCertificateImage"] = CommonUtils.convertImagesToBase64(
                selectedDeathCertificateImages);
          }
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data["vehicleImage"] =
              CommonUtils.convertImagesToBase64(selectedVehicleImages);
        }
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
        }
        break;
      case RecordPtpWhichForm.customerNonContactableCall:
        data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
        data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
        data["contactNo"] = selectContactEntity?.phoneNumber;
        data["comments"] = comments ?? "";
        break;
      case RecordPtpWhichForm.customerNonContactableVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
        data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
        data["address"] = selectAddressEntity?.address().toString();
        data["comments"] = comments ?? "";
        if (selectSubDispositionEntity?.name == kDoorLocked) {
          data["visitTypeProof"] = selectProofOfVisitEntity?.name ?? "";
          if (selectProofOfVisitEntity?.name == kOther) {
            data["mentionText"] = mentionText ?? "";
          }
          data["imageProof"] =
              CommonUtils.convertImagesToBase64(selectedProofOfImages);
          data["isVehicleSeen"] =
              selectedVehicleSeenOption == kYes ? true : false;
          if (selectedVehicleSeenOption == kYes) {
            data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
            if (selectedVehicleImages.isNotEmpty) {
              data["vehicleImage"] =
                  CommonUtils.convertImagesToBase64(selectedVehicleImages);
            }
          }
        }
        if (selectSubDispositionEntity?.name == kCustomerNotAvailableAddress ||
            selectSubDispositionEntity?.name == kCustomerOutOFStation ||
            selectSubDispositionEntity?.name ==
                kCustomerNotTrackableAndVehicleTraceable) {
          data["isVehicleSeen"] =
              selectedVehicleSeenOption == kYes ? true : false;
          if (selectedVehicleSeenOption == kYes) {
            data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
            if (selectedVehicleImages.isNotEmpty) {
              data["vehicleImage"] =
                  CommonUtils.convertImagesToBase64(selectedVehicleImages);
            }
          }
        }
        break;
      case RecordPtpWhichForm.paymentDoneByCustomerCall:
        data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
        data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
        data["comments"] = comments ?? "";
        break;
      case RecordPtpWhichForm.paymentDoneByCustomerVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
        data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
        data["comments"] = comments ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data["vehicleImage"] =
                CommonUtils.convertImagesToBase64(selectedVehicleImages);
          }
        }
        break;
      case RecordPtpWhichForm.sendPaymentLinkCall:
        data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
        data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
        data["comments"] = comments ?? "";
        break;
      case RecordPtpWhichForm.sendPaymentLinkVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
        data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
        data["comments"] = comments ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data["vehicleImage"] =
                CommonUtils.convertImagesToBase64(selectedVehicleImages);
          }
        }
        break;
      case RecordPtpWhichForm.collectPaymentVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
        data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
        data["comments"] = comments ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data["vehicleImage"] =
                CommonUtils.convertImagesToBase64(selectedVehicleImages);
          }
        }
        break;
      case RecordPtpWhichForm.collectPaymentVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
        data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
        data["comments"] = comments ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data["vehicleImage"] =
                CommonUtils.convertImagesToBase64(selectedVehicleImages);
          }
        }
        break;
      default:
        break;
    }
    return data;
  }
}
