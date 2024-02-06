import "package:equatable/equatable.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../../payment/domain/entities/transaction_type_entity.dart";
import "media_upload_entity.dart";
import "record_ptp_enums.dart";
import "package:image_picker/image_picker.dart";

class RecordPtpEntity with EquatableMixin {
  RecordPtpEntity({
    this.allocatedAccountEntity,
    this.modeOfContact = const [],
    this.selectModeOfContact,
    this.transactionType,
    this.personContactedEntities = const [],
    this.selectPersonContactedEntity,
    this.dispositionEntities = const [],
    this.selectDispositionEntity,
    this.subDispositionEntities = const [],
    this.selectSubDispositionEntity,
    this.amount,
    this.date,
    this.calenderDate,
    this.time,
    this.vehicleWithEntities = const [],
    this.selectVehicleWithEntity,
    this.proofOfVisitEntities = const [],
    this.selectProofOfVisitEntity,
    this.addressEntities = const [],
    this.selectAddressEntity,
    this.contactEntities = const [],
    this.selectContactEntity,
    this.comments,
    this.mentionText,
    this.haveYouSeenVehicleOptions = const [],
    this.selectedVehicleSeenOption,
    this.selectedHaveSeenFIROption,
    this.selectedInsuranceClaimFormOption,
    this.selectedVehicleImages = const [],
    this.selectedInsuranceClaimFormImages = const [],
    this.selectedProofOfImages = const [],
    this.selectedFIRImages = const [],
    this.selectedDeathCertificateImages = const [],
    this.uploadedVehicleImages,
    this.uploadedInsuranceClaimFormImages,
    this.uploadedFIRImages,
    this.uploadedProofOfImages,
    this.uploadedDeathCertificateImages,
    this.selectedSupervisorVisitStatus,
    this.longitude,
    this.latitude,
    this.isSendPaymentLinkStatus,
    this.isCollectPaymentStatus,
    this.isModeOfContactEnable,
    this.selectedAddressIndex = -1,
    this.selectedPhoneIndex = -1,
    this.contactNumberText = "",
    this.contactAddressText = "",
    this.contactFullAddress = "",
    this.isAllocatedUser,
    this.isOffline,
    this.isSubmitEnable,
    this.ptpDateList,
    this.userId,
    this.superVisorVisitStatus,
    this.customerTraceableStatusTypes,
  });
  AllocatedAccountEntity? allocatedAccountEntity;
  List<String> modeOfContact;
  String? selectModeOfContact;
  List<TransactionType>? transactionType;
  List<ConfigurationsDataCommonEntity> personContactedEntities;
  ConfigurationsDataCommonEntity? selectPersonContactedEntity;
  List<DispositionDataOfflineModelEntity> dispositionEntities;
  DispositionDataOfflineModelEntity? selectDispositionEntity;
  List<SubDispositionDataOfflineModelEntity> subDispositionEntities;
  SubDispositionDataOfflineModelEntity? selectSubDispositionEntity;
  double? amount;
  DateTime? date;
  String? calenderDate;
  String? time;
  List<ConfigurationsDataCommonEntity> vehicleWithEntities;
  ConfigurationsDataCommonEntity? selectVehicleWithEntity;
  List<ConfigurationsDataCommonEntity> proofOfVisitEntities;
  ConfigurationsDataCommonEntity? selectProofOfVisitEntity;
  List<AddressEntity> addressEntities;
  AddressEntity? selectAddressEntity;
  List<ContactNumberEntity> contactEntities;
  ContactNumberEntity? selectContactEntity;
  String? comments;
  String? mentionText;
  List<String> haveYouSeenVehicleOptions;
  String? selectedVehicleSeenOption;
  String? selectedHaveSeenFIROption;
  String? selectedInsuranceClaimFormOption;
  List<XFile> selectedVehicleImages;
  List<XFile> selectedInsuranceClaimFormImages;
  List<XFile> selectedProofOfImages;
  List<XFile> selectedFIRImages;
  List<XFile> selectedDeathCertificateImages;
  List<MediaUploadEntity>? uploadedVehicleImages;
  List<MediaUploadEntity>? uploadedInsuranceClaimFormImages;
  List<MediaUploadEntity>? uploadedProofOfImages;
  List<MediaUploadEntity>? uploadedFIRImages;
  List<MediaUploadEntity>? uploadedDeathCertificateImages;
  bool? selectedSupervisorVisitStatus;
  double? longitude;
  double? latitude;
  bool? isSendPaymentLinkStatus;
  bool? isCollectPaymentStatus;
  bool? isModeOfContactEnable;
  int? selectedAddressIndex;
  int? selectedPhoneIndex;
  String? contactNumberText;
  String? contactAddressText;
  String? contactFullAddress;
  bool? isAllocatedUser;
  bool? isOffline;
  bool? isSubmitEnable;
  List<DateTime>? ptpDateList;
  String? userId;
  SuperVisorVisitStatusTypes? superVisorVisitStatus;
  CustomerTraceableStatusTypes? customerTraceableStatusTypes;
  @override
  List<Object?> get props => [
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
        uploadedVehicleImages,
        uploadedInsuranceClaimFormImages,
        uploadedDeathCertificateImages,
        uploadedProofOfImages,
        uploadedFIRImages,
        selectedHaveSeenFIROption,
        selectedFIRImages,
        selectedSupervisorVisitStatus,
        calenderDate,
        latitude,
        longitude,
        isSendPaymentLinkStatus,
        isCollectPaymentStatus,
        isModeOfContactEnable,
        transactionType,
        selectedAddressIndex,
        selectedPhoneIndex,
        contactNumberText,
        contactAddressText,
        isAllocatedUser,
        isOffline,
        isSubmitEnable,
        userId,
        superVisorVisitStatus,
        customerTraceableStatusTypes,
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
      "hpaNo": allocatedAccountEntity?.loanAccountNumber ?? "",
      "contactMode": selectModeOfContact.toString().toUpperCase(),
      "disposition": selectDispositionEntity?.name ?? "",
    };
    if (comments != null) {
      data["comments"] = comments;
    }
    if (allocatedAccountEntity?.customerEmail != null) {
      data["customerEmail"] = allocatedAccountEntity?.customerEmail?.trim();
    }
    if (allocatedAccountEntity?.clusterId != null) {
      data["clusterId"] = allocatedAccountEntity?.clusterId;
    }
    if (allocatedAccountEntity?.customerName != null) {
      data["customerName"] = allocatedAccountEntity?.customerName?.trim();
    }
    data["allocatedUser"] = userId;
    if (selectModeOfContact == kVisit) {
      data["longitude"] = longitude.toString();
      data["latitude"] = latitude.toString();
    }
    if (selectSubDispositionEntity?.name != null) {
      data["subDisposition"] = selectSubDispositionEntity?.name ?? "";
    }
    if (selectDispositionEntity?.actionCode != null &&
        (selectDispositionEntity?.actionCode ?? "").isNotEmpty) {
      data["actionCode"] = selectDispositionEntity?.actionCode ?? "";
    } else if (selectSubDispositionEntity?.actionCode != null) {
      data["actionCode"] = selectSubDispositionEntity?.actionCode ?? "";
    }

    data["autoFollowupDays"] = selectSubDispositionEntity?.autoFollowupDays;
    data["autoFollowupUnpaid"] = selectSubDispositionEntity?.autoFollowupUnpaid;
    data["autoFollowupMonthEnd"] =
        selectSubDispositionEntity?.autoFollowupMonthEnd;
    data["enableSupervisorVisitFlag"] =
        selectSubDispositionEntity?.enableSupervisorFlag;
    if (selectedSupervisorVisitStatus ?? false) {
      data["enableSRVisit"] = selectedSupervisorVisitStatus;
    }

    ContactNumberEntity? contactNumberEntity =
        allocatedAccountEntity?.contactNumberList?.firstWhere((element) =>
            element.type?.toLowerCase() == kPrimaryNumber.toLowerCase());
    if ((contactNumberEntity?.phoneNumber ?? "").isNotEmpty) {
      data["contactNo"] = contactNumberEntity?.phoneNumber.toString();
    }

    switch (whichCase) {
      case RecordPtpWhichForm.promiseToPayCall:
        data["ptpAmount"] = amount?.toDouble();
        data["ptpDate"] = DateTimeHelper.changeDateFormatRecordPtp(date);
        data["time"] = time;
        data["address"] = contactFullAddress;
        break;
      case RecordPtpWhichForm.promiseToPayWalkInBranchCall:
        data["ptpAmount"] = amount?.toDouble();
        data["ptpDate"] = DateTimeHelper.changeDateFormatRecordPtp(date);
        break;
      case RecordPtpWhichForm.followupCall:
        if (allocatedAccountEntity?.lineOfBusiness == kBFE) {
          data["followUpDate"] = calenderDate?.replaceAll('/', '-');
        } else {
          data["followUpDate"] = DateTimeHelper.changeDateFormatRecordPtp(date);
        }
        data["contactNo"] = contactNumberText;
        break;
      case RecordPtpWhichForm.promiseToPayVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["ptpAmount"] = amount?.toDouble();
        data["ptpDate"] = DateTimeHelper.changeDateFormatRecordPtp(date);
        data["time"] = time;
        data["address"] = contactFullAddress;
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data["vehicleImageData"] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        break;
      case RecordPtpWhichForm.promiseToPayWalkInBranchVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["ptpAmount"] = amount?.toDouble();
        data["ptpDate"] = DateTimeHelper.changeDateFormatRecordPtp(date);
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data["vehicleImageData"] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        break;
      case RecordPtpWhichForm.followupVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["address"] = contactFullAddress;
        if (allocatedAccountEntity?.lineOfBusiness == kBFE) {
          data["followUpDate"] = calenderDate?.replaceAll('/', '-');
        } else {
          data["followUpDate"] = DateTimeHelper.changeDateFormatRecordPtp(date);
        }
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data["vehicleImageData"] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        break;
      case RecordPtpWhichForm.willNotPayCall:
        break;
      case RecordPtpWhichForm.willNotPayVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        data["isInsuranceClaimSeen"] =
            selectedInsuranceClaimFormOption == kYes ? true : false;
        data["isFIRSeen"] = selectedHaveSeenFIROption == kYes ? true : false;
        if (selectSubDispositionEntity?.name == kInsuranceClaimPending) {
          if (selectedInsuranceClaimFormOption == kYes &&
              selectedInsuranceClaimFormImages.isNotEmpty) {
            data["insuranceClaimFormImageData"] =
                uploadedInsuranceClaimFormImages
                        ?.map((e) => e.toMap())
                        .toList() ??
                    [];
          }
        }
        if (selectSubDispositionEntity?.name == kVehicleTheftStolen) {
          if (selectedHaveSeenFIROption == kYes &&
              selectedFIRImages.isNotEmpty) {
            data["firData"] =
                uploadedFIRImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data["vehicleImageData"] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
        }
        break;
      case RecordPtpWhichForm.canNotPayCall:
        if (selectSubDispositionEntity?.name == kCustomerExpired) {
          if (selectedDeathCertificateImages.isNotEmpty) {
            data["deathCertificateImageData"] = uploadedDeathCertificateImages
                    ?.map((e) => e.toMap())
                    .toList() ??
                [];
          }
        }
        break;
      case RecordPtpWhichForm.canNotPayVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        data["isInsuranceClaimSeen"] =
            selectedInsuranceClaimFormOption == kYes ? true : false;
        data["isFIRSeen"] = selectedHaveSeenFIROption == kYes ? true : false;
        if (selectSubDispositionEntity?.name == kInsuranceClaimPending) {
          if (selectedInsuranceClaimFormOption == kYes &&
              selectedInsuranceClaimFormImages.isNotEmpty) {
            data["insuranceClaimFormImageData"] =
                uploadedInsuranceClaimFormImages
                        ?.map((e) => e.toMap())
                        .toList() ??
                    [];
          }
        }
        if (selectSubDispositionEntity?.name == kVehicleTheftStolen) {
          if (selectedHaveSeenFIROption == kYes &&
              selectedFIRImages.isNotEmpty) {
            data["firData"] =
                uploadedFIRImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        if (selectSubDispositionEntity?.name == kCustomerExpired) {
          if (selectedDeathCertificateImages.isNotEmpty) {
            data["deathCertificateImageData"] = uploadedDeathCertificateImages
                    ?.map((e) => e.toMap())
                    .toList() ??
                [];
          }
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data["vehicleImageData"] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
        }
        break;
      case RecordPtpWhichForm.customerNonContactableCall:
        data["contactNo"] = contactNumberText;
        break;
      case RecordPtpWhichForm.customerNonContactableVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["address"] = contactFullAddress;
        if (selectSubDispositionEntity?.name == kDoorLocked) {
          data["visitTypeProof"] = selectProofOfVisitEntity?.name ?? "";
          if (selectProofOfVisitEntity?.name == kOther) {
            data["mentionText"] = mentionText ?? "";
          }
          data["imageProofData"] =
              uploadedProofOfImages?.map((e) => e.toMap()).toList() ?? [];
          data["isVehicleSeen"] =
              selectedVehicleSeenOption == kYes ? true : false;
          if (selectedVehicleSeenOption == kYes) {
            data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
            if (selectedVehicleImages.isNotEmpty) {
              data["vehicleImageData"] =
                  uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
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
              data["vehicleImageData"] =
                  uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
            }
          }
        }
        break;
      case RecordPtpWhichForm.paymentDoneByCustomerCall:
        break;
      case RecordPtpWhichForm.paymentDoneByCustomerVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data["vehicleImageData"] =
                uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        break;
      case RecordPtpWhichForm.sendPaymentLinkCall:
        break;
      case RecordPtpWhichForm.sendPaymentLinkVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data["vehicleImageData"] =
                uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        break;
      case RecordPtpWhichForm.collectPaymentVisit:
        data["personContacted"] = selectPersonContactedEntity?.name ?? "";
        data["isVehicleSeen"] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data["vehicleIsWith"] = selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data["vehicleImageData"] =
                uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        List<Map<String, dynamic>> listTransactionDetails = [];
        transactionType?.forEach(
          (element) {
            Map<String, dynamic> transactionDetail = {
              "transactionTypeDesc": element.name,
              "transactionAmount": element.value,
            };
            listTransactionDetails.add(transactionDetail);
          },
        );
        if (listTransactionDetails.isNotEmpty) {
          data["transactionDetails"] = listTransactionDetails;
        }
        break;
      default:
        break;
    }
    return data;
  }

  List<UploadMediaS3Model> getMediaFiles() {
    List<UploadMediaS3Model> uploadFiles = [];
    RecordPtpWhichForm? whichCase = whichFormCase();
    switch (whichCase) {
      case RecordPtpWhichForm.promiseToPayVisit:
      case RecordPtpWhichForm.promiseToPayWalkInBranchVisit:
      case RecordPtpWhichForm.followupVisit:
      case RecordPtpWhichForm.paymentDoneByCustomerVisit:
      case RecordPtpWhichForm.sendPaymentLinkVisit:
      case RecordPtpWhichForm.collectPaymentVisit:
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedVehicleImages,
              uploadMediaType: UploadMediaType.vehicleImage));
        }
        break;
      case RecordPtpWhichForm.willNotPayVisit:
        if (selectSubDispositionEntity?.name == kInsuranceClaimPending) {
          if (selectedInsuranceClaimFormOption == kYes &&
              selectedInsuranceClaimFormImages.isNotEmpty) {
            uploadFiles.add(UploadMediaS3Model(
                mediaFilesList: selectedInsuranceClaimFormImages,
                uploadMediaType: UploadMediaType.insuranceClaimImage));
          }
        }
        if (selectSubDispositionEntity?.name == kVehicleTheftStolen) {
          if (selectedHaveSeenFIROption == kYes &&
              selectedFIRImages.isNotEmpty) {
            uploadFiles.add(UploadMediaS3Model(
                mediaFilesList: selectedFIRImages,
                uploadMediaType: UploadMediaType.firImage));
          }
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedVehicleImages,
              uploadMediaType: UploadMediaType.vehicleImage));
        }
        break;
      case RecordPtpWhichForm.canNotPayCall:
        if (selectSubDispositionEntity?.name == kCustomerExpired) {
          if (selectedDeathCertificateImages.isNotEmpty) {
            uploadFiles.add(UploadMediaS3Model(
                mediaFilesList: selectedDeathCertificateImages,
                uploadMediaType: UploadMediaType.deathCertificateImage));
          }
        }
        break;
      case RecordPtpWhichForm.canNotPayVisit:
        if (selectSubDispositionEntity?.name == kInsuranceClaimPending) {
          if (selectedInsuranceClaimFormOption == kYes &&
              selectedInsuranceClaimFormImages.isNotEmpty) {
            uploadFiles.add(UploadMediaS3Model(
                mediaFilesList: selectedInsuranceClaimFormImages,
                uploadMediaType: UploadMediaType.insuranceClaimImage));
          }
        }
        if (selectSubDispositionEntity?.name == kVehicleTheftStolen) {
          if (selectedHaveSeenFIROption == kYes &&
              selectedFIRImages.isNotEmpty) {
            uploadFiles.add(UploadMediaS3Model(
                mediaFilesList: selectedFIRImages,
                uploadMediaType: UploadMediaType.firImage));
          }
        }
        if (selectSubDispositionEntity?.name == kCustomerExpired) {
          if (selectedDeathCertificateImages.isNotEmpty) {
            uploadFiles.add(UploadMediaS3Model(
                mediaFilesList: selectedDeathCertificateImages,
                uploadMediaType: UploadMediaType.deathCertificateImage));
          }
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedVehicleImages,
              uploadMediaType: UploadMediaType.vehicleImage));
        }

        break;
      case RecordPtpWhichForm.customerNonContactableVisit:
        if (selectSubDispositionEntity?.name == kDoorLocked) {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedProofOfImages,
              uploadMediaType: UploadMediaType.proofOfImage));
          if (selectedVehicleImages.isNotEmpty) {
            uploadFiles.add(UploadMediaS3Model(
                mediaFilesList: selectedVehicleImages,
                uploadMediaType: UploadMediaType.vehicleImage));
          }
        }
        if (selectSubDispositionEntity?.name == kCustomerNotAvailableAddress ||
            selectSubDispositionEntity?.name == kCustomerOutOFStation ||
            selectSubDispositionEntity?.name ==
                kCustomerNotTrackableAndVehicleTraceable) {
          if (selectedVehicleImages.isNotEmpty) {
            uploadFiles.add(UploadMediaS3Model(
                mediaFilesList: selectedVehicleImages,
                uploadMediaType: UploadMediaType.vehicleImage));
          }
        }
        break;
      default:
        break;
    }
    return uploadFiles;
  }

  void setMediaFilesToEntity(
      Map<UploadMediaType, List<MediaUploadEntity>> mediaFiles) {
    for (var element in mediaFiles.entries) {
      switch (element.key) {
        case UploadMediaType.vehicleImage:
          uploadedVehicleImages = element.value;
          break;
        case UploadMediaType.insuranceClaimImage:
          uploadedInsuranceClaimFormImages = element.value;
          break;
        case UploadMediaType.proofOfImage:
          uploadedProofOfImages = element.value;
          break;
        case UploadMediaType.firImage:
          uploadedFIRImages = element.value;
          break;
        case UploadMediaType.deathCertificateImage:
          uploadedDeathCertificateImages = element.value;
          break;
        default:
          break;
      }
    }
  }
}

class UploadMediaS3Model {
  final UploadMediaType uploadMediaType;
  final List<XFile> mediaFilesList;

  UploadMediaS3Model(
      {required this.uploadMediaType, required this.mediaFilesList});
}
