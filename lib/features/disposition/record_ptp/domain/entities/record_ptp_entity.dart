import "package:equatable/equatable.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/utils/date_time_helper.dart";
import "../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "../../../../data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "../../../../data_sync/outbound/data/models/record_ptp_request_mapper.dart";
import "../../../../payment/domain/entities/transaction_type_entity.dart";
import "media_upload_entity.dart";
import "quick_pay_entity.dart";
import "record_ptp_enums.dart";
import "package:image_picker/image_picker.dart";
import "package:collection/collection.dart";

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
    this.selectAddressEntity,
    this.selectContactEntity,
    this.comments,
    this.mentionText,
    this.haveYouSeenVehicleOptions = const [],
    this.selectedVehicleSeenOption,
    this.selectedHaveSeenFIROption,
    this.selectedInsuranceClaimFormOption,
    this.selectedVehicleImages = const [],
    this.selectedVehicleInsuranceImages = const [],
    this.selectedInsuranceClaimFormImages = const [],
    this.selectedProofOfImages = const [],
    this.selectedFIRImages = const [],
    this.selectedDeathCertificateImages = const [],
    this.uploadedVehicleImages,
    this.uploadedVehicleInsuranceImages,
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
    this.isAccountBadDebt,
    this.isAccountDisposalLoss = false,
    this.isSubmitEnable,
    this.ptpDateList,
    this.userId,
    this.superVisorVisitStatus,
    this.customerTraceableStatusTypes,
    this.totalConsumedLimit,
    this.selectedMedicalReportsImages = const [],
    this.selectedNotaryAgreementImages = const [],
    this.selectedGovtLetterImages = const [],
    this.selectedConsentLetterImages = const [],
    this.uploadedConsentLetterImages,
    this.uploadMedicalReportsImages,
    this.uploadNotaryAgreementImages,
    this.uploadGovtLetterImages,
    this.isSupervisor,
    this.allowLinkedLoanDisposition,
    this.linkedLoanCount,
    this.isUserHasLimitedAccess = false,
    this.consumedLimitType = ConsumedLimitType.withInLimit,
    this.isContactUnverified = false,
    this.primaryContactNo = "",
    this.isUserResigned = false,
    this.isSme = false,
    this.afcAmount,
    this.quickPayData,
    this.selectedSurrenderLetterImages = const [],
    this.uploadedSurrenderLetterImages,
  });

  AllocatedAccountEntity? allocatedAccountEntity;
  List<String> modeOfContact;
  String? selectModeOfContact;
  List<TransactionTypeData>? transactionType;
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
  AddressEntity? selectAddressEntity;
  ContactNumberEntity? selectContactEntity;
  String? comments;
  String? mentionText;
  List<String> haveYouSeenVehicleOptions;
  String? selectedVehicleSeenOption;
  String? selectedHaveSeenFIROption;
  String? selectedInsuranceClaimFormOption;
  List<XFile> selectedVehicleImages;
  List<XFile> selectedVehicleInsuranceImages;
  List<XFile> selectedInsuranceClaimFormImages;
  List<XFile> selectedProofOfImages;
  List<XFile> selectedFIRImages;
  List<XFile> selectedDeathCertificateImages;
  List<XFile> selectedConsentLetterImages;
  List<XFile> selectedMedicalReportsImages;
  List<XFile> selectedGovtLetterImages;
  List<XFile> selectedNotaryAgreementImages;
  List<XFile> selectedSurrenderLetterImages;
  List<MediaUploadEntity>? uploadedVehicleImages;
  List<MediaUploadEntity>? uploadedVehicleInsuranceImages;
  List<MediaUploadEntity>? uploadedInsuranceClaimFormImages;
  List<MediaUploadEntity>? uploadedProofOfImages;
  List<MediaUploadEntity>? uploadedFIRImages;
  List<MediaUploadEntity>? uploadedDeathCertificateImages;
  List<MediaUploadEntity>? uploadedConsentLetterImages;
  List<MediaUploadEntity>? uploadMedicalReportsImages;
  List<MediaUploadEntity>? uploadGovtLetterImages;
  List<MediaUploadEntity>? uploadNotaryAgreementImages;
  List<MediaUploadEntity>? uploadedSurrenderLetterImages;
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
  bool? isAccountBadDebt;
  bool isAccountDisposalLoss;
  bool? isSubmitEnable;
  List<DateTime>? ptpDateList;
  String? userId;
  SuperVisorVisitStatusTypes? superVisorVisitStatus;
  CustomerTraceableStatusTypes? customerTraceableStatusTypes;
  int? totalConsumedLimit;
  bool? isSupervisor;
  bool? allowLinkedLoanDisposition;
  int? linkedLoanCount;
  ConsumedLimitType consumedLimitType;
  bool? isUserHasLimitedAccess;
  bool? isUserResigned;
  bool isContactUnverified;
  String primaryContactNo;
  bool? isSme;
  double? afcAmount;
  QuickPayData? quickPayData;

  @override
  List<Object?> get props => [
        isUserResigned,
        isUserHasLimitedAccess,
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
        selectAddressEntity,
        selectContactEntity,
        comments,
        mentionText,
        haveYouSeenVehicleOptions,
        selectedVehicleSeenOption,
        selectedVehicleImages,
        selectedVehicleInsuranceImages,
        selectedProofOfImages,
        proofOfVisitEntities,
        selectProofOfVisitEntity,
        selectedInsuranceClaimFormOption,
        selectedInsuranceClaimFormImages,
        selectedSurrenderLetterImages,
        uploadedVehicleImages,
        uploadedVehicleInsuranceImages,
        uploadedInsuranceClaimFormImages,
        uploadedDeathCertificateImages,
        uploadedProofOfImages,
        uploadedFIRImages,
        uploadedSurrenderLetterImages,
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
        isAccountBadDebt,
        isAccountDisposalLoss,
        isSubmitEnable,
        userId,
        superVisorVisitStatus,
        customerTraceableStatusTypes,
        totalConsumedLimit,
        selectedConsentLetterImages,
        selectedMedicalReportsImages,
        selectedGovtLetterImages,
        selectedNotaryAgreementImages,
        uploadMedicalReportsImages,
        uploadGovtLetterImages,
        uploadNotaryAgreementImages,
        isSupervisor,
        allowLinkedLoanDisposition,
        linkedLoanCount,
        consumedLimitType,
        isContactUnverified,
        primaryContactNo,
        isSme,
        afcAmount,
        quickPayData,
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
    } else if (selectModeOfContact == kCall &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCustomerReadyToSettle) {
      return RecordPtpWhichForm.customerReadySettleCall;
    } else if (selectModeOfContact == kVisit &&
        selectDispositionEntity != null &&
        selectDispositionEntity!.name == kCustomerReadyToSettle &&
        selectPersonContactedEntity != null) {
      return RecordPtpWhichForm.customerReadySettleVisit;
    }
    return null;
  }

  Map<String, dynamic> toJson() {
    RecordPtpWhichForm? whichCase = whichFormCase();
    Map<String, dynamic> data = {
      RecordPtpRequestMapper.hpaNo:
          allocatedAccountEntity?.loanAccountNumber ?? "",
      RecordPtpRequestMapper.contactMode:
          selectModeOfContact.toString().toUpperCase(),
      RecordPtpRequestMapper.disposition: selectDispositionEntity?.name ?? "",
      RecordPtpRequestMapper.dispositionSubmitDate:
          DateTimeHelper.getCurrentCreationDate(),
      RecordPtpRequestMapper.isSupervisor: isSupervisor,
      RecordPtpRequestMapper.allowLinkedLoanDisposition:
          allowLinkedLoanDisposition,
      RecordPtpRequestMapper.isSme: isSme,
    };
    data[RecordPtpRequestMapper.primaryContactNo] =
        CommonUtils.getPrimaryContactNumber(
      allocatedAccountEntity?.contactNumberList ?? [],
    );
    data[RecordPtpRequestMapper.isContactUnverified] = isContactUnverified;
    if (comments != null) {
      data[RecordPtpRequestMapper.comments] = comments;
    }
    if (allocatedAccountEntity?.customerEmail != null) {
      data[RecordPtpRequestMapper.customerEmail] =
          allocatedAccountEntity?.customerEmail?.trim();
    }
    if (allocatedAccountEntity?.clusterId != null) {
      data[RecordPtpRequestMapper.clusterId] =
          allocatedAccountEntity?.clusterId;
    }

    if (allocatedAccountEntity?.customerName != null &&
        allocatedAccountEntity?.customerName?.isNotEmpty == true) {
      data[RecordPtpRequestMapper.customerName] =
          allocatedAccountEntity?.customerName?.trim();
    } else if (allocatedAccountEntity?.accountName != null) {
      data[RecordPtpRequestMapper.customerName] =
          allocatedAccountEntity?.accountName.trim();
    }

    data[RecordPtpRequestMapper.allocatedUser] = userId;
    if (selectModeOfContact == kVisit) {
      data[RecordPtpRequestMapper.longitude] = longitude.toString();
      data[RecordPtpRequestMapper.latitude] = latitude.toString();
    }
    if (selectSubDispositionEntity?.name != null) {
      data[RecordPtpRequestMapper.subDisposition] =
          selectSubDispositionEntity?.name ?? "";
    }
    if (selectDispositionEntity?.actionCode != null &&
        (selectDispositionEntity?.actionCode ?? "").isNotEmpty) {
      data[RecordPtpRequestMapper.actionCode] =
          selectDispositionEntity?.actionCode ?? "";
    } else if (selectSubDispositionEntity?.actionCode != null) {
      data[RecordPtpRequestMapper.actionCode] =
          selectSubDispositionEntity?.actionCode ?? "";
    }

    data[RecordPtpRequestMapper.autoFollowupDays] =
        selectSubDispositionEntity?.autoFollowupDays;
    data[RecordPtpRequestMapper.autoFollowupUnpaid] =
        selectSubDispositionEntity?.autoFollowupUnpaid;
    data[RecordPtpRequestMapper.autoFollowupMonthEnd] =
        selectSubDispositionEntity?.autoFollowupMonthEnd;
    data[RecordPtpRequestMapper.enableSupervisorVisitFlag] =
        selectSubDispositionEntity?.enableSupervisorFlag;
    if (selectedSupervisorVisitStatus ?? false) {
      data[RecordPtpRequestMapper.enableSRVisit] =
          selectedSupervisorVisitStatus;
    }

    ContactNumberEntity? contactNumberEntity =
        allocatedAccountEntity?.contactNumberList?.firstWhereOrNull((element) =>
            element.type?.toLowerCase() == kPrimaryNumber.toLowerCase());
    if ((contactNumberEntity?.phoneNumber ?? "").isNotEmpty) {
      data[RecordPtpRequestMapper.contactNo] =
          contactNumberEntity?.phoneNumber.toString();
    }

    if (selectedPhoneIndex != -1 &&
        selectDispositionEntity?.name != kCustomerNonContactble) {
      ContactNumberEntity? invalidContactNumberEntity =
          allocatedAccountEntity?.contactNumberList?[selectedPhoneIndex ?? 0];
      if (invalidContactNumberEntity?.isInvalidContactNumber ?? false) {
        data[RecordPtpRequestMapper.isValidContactNumber] = true;
      }
    }
    switch (whichCase) {
      case RecordPtpWhichForm.promiseToPayCall:
        data[RecordPtpRequestMapper.ptpAmount] = amount?.toDouble();
        data[RecordPtpRequestMapper.ptpDate] =
            DateTimeHelper.changeDateFormatRecordPtp(date);
        data[RecordPtpRequestMapper.time] = time;
        data[RecordPtpRequestMapper.address] = contactFullAddress;
        break;
      case RecordPtpWhichForm.promiseToPayWalkInBranchCall:
        data[RecordPtpRequestMapper.ptpAmount] = amount?.toDouble();
        data[RecordPtpRequestMapper.ptpDate] =
            DateTimeHelper.changeDateFormatRecordPtp(date);
        break;
      case RecordPtpWhichForm.followupCall:
        if (allocatedAccountEntity?.lineOfBusiness == kBFE) {
          data[RecordPtpRequestMapper.followUpDate] =
              calenderDate?.replaceAll("/", "-");
        } else {
          data[RecordPtpRequestMapper.followUpDate] =
              DateTimeHelper.changeDateFormatRecordPtp(date);
        }
        data[RecordPtpRequestMapper.contactNo] = contactNumberText;
        break;
      case RecordPtpWhichForm.promiseToPayVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.ptpAmount] = amount?.toDouble();
        data[RecordPtpRequestMapper.ptpDate] =
            DateTimeHelper.changeDateFormatRecordPtp(date);
        data[RecordPtpRequestMapper.time] = time;
        data[RecordPtpRequestMapper.address] = contactFullAddress;
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleImageData] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        break;
      case RecordPtpWhichForm.promiseToPayWalkInBranchVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.ptpAmount] = amount?.toDouble();
        data[RecordPtpRequestMapper.ptpDate] =
            DateTimeHelper.changeDateFormatRecordPtp(date);
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleImageData] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        break;
      case RecordPtpWhichForm.followupVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.address] = contactFullAddress;
        if (allocatedAccountEntity?.lineOfBusiness == kBFE) {
          data[RecordPtpRequestMapper.followUpDate] =
              calenderDate?.replaceAll("/", "-");
        } else {
          data[RecordPtpRequestMapper.followUpDate] =
              DateTimeHelper.changeDateFormatRecordPtp(date);
        }
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleImageData] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        break;
      case RecordPtpWhichForm.willNotPayCall:
        break;
      case RecordPtpWhichForm.willNotPayVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        data[RecordPtpRequestMapper.isInsuranceClaimSeen] =
            selectedInsuranceClaimFormOption == kYes ? true : false;
        data[RecordPtpRequestMapper.isFIRSeen] =
            selectedHaveSeenFIROption == kYes ? true : false;
        if (selectSubDispositionEntity?.name == kInsuranceClaimPending) {
          if (selectedInsuranceClaimFormOption == kYes &&
              selectedInsuranceClaimFormImages.isNotEmpty) {
            data[RecordPtpRequestMapper.insuranceClaimFormImageData] =
                uploadedInsuranceClaimFormImages
                        ?.map((e) => e.toMap())
                        .toList() ??
                    [];
          }
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kWillNotPayVehicleTheftStolen.toLowerCase()}") {
          if (selectedHaveSeenFIROption == kYes &&
              selectedFIRImages.isNotEmpty) {
            data[RecordPtpRequestMapper.firData] =
                uploadedFIRImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        if ((selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kVehicleAccident.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kWillNotPayVehicleTheftStolen.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kInsuranceClaimRejected.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kInsuranceClaimPending.toLowerCase()}") &&
            selectedVehicleInsuranceImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleInsuranceImageData] =
              uploadedVehicleInsuranceImages?.map((e) => e.toMap()).toList() ??
                  [];
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleImageData] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
        }

        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerCriticallyIll.toLowerCase()}") {
          data[RecordPtpRequestMapper.medicalReportImageData] =
              uploadMedicalReportsImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerInJail.toLowerCase()}") {
          data[RecordPtpRequestMapper.firData] =
              uploadedFIRImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerHasSubleasedTheVehicle.toLowerCase()}") {
          data[RecordPtpRequestMapper.notaryAgreementImageData] =
              uploadNotaryAgreementImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
                "${kVehicleSeizedByGovt.toLowerCase()}" ||
            selectSubDispositionEntity?.name.toLowerCase() ==
                "${kVehicleSeizedAgency.toLowerCase()}") {
          data[RecordPtpRequestMapper.vehicleSeizeImageData] =
              uploadGovtLetterImages?.map((e) => e.toMap()).toList() ?? [];
        }
        break;
      case RecordPtpWhichForm.canNotPayCall:
        if (selectSubDispositionEntity?.name == kCustomerExpired) {
          if (selectedDeathCertificateImages.isNotEmpty) {
            data[RecordPtpRequestMapper.deathCertificateImageData] =
                uploadedDeathCertificateImages
                        ?.map((e) => e.toMap())
                        .toList() ??
                    [];
          }
        }
        break;
      case RecordPtpWhichForm.canNotPayVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        data[RecordPtpRequestMapper.isInsuranceClaimSeen] =
            selectedInsuranceClaimFormOption == kYes ? true : false;
        data[RecordPtpRequestMapper.isFIRSeen] =
            selectedHaveSeenFIROption == kYes ? true : false;
        if (selectSubDispositionEntity?.name == kInsuranceClaimPending) {
          if (selectedInsuranceClaimFormOption == kYes &&
              selectedInsuranceClaimFormImages.isNotEmpty) {
            data[RecordPtpRequestMapper.insuranceClaimFormImageData] =
                uploadedInsuranceClaimFormImages
                        ?.map((e) => e.toMap())
                        .toList() ??
                    [];
          }
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCanNotPayVehicleTheftStolen.toLowerCase()}") {
          if (selectedHaveSeenFIROption == kYes &&
              selectedFIRImages.isNotEmpty) {
            data[RecordPtpRequestMapper.firData] =
                uploadedFIRImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        if (selectSubDispositionEntity?.name == kCustomerExpired) {
          if (selectedDeathCertificateImages.isNotEmpty) {
            data[RecordPtpRequestMapper.deathCertificateImageData] =
                uploadedDeathCertificateImages
                        ?.map((e) => e.toMap())
                        .toList() ??
                    [];
          }
        }
        if ((selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kVehicleAccident.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kCanNotPayVehicleTheftStolen.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kInsuranceClaimRejected.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kInsuranceClaimPending.toLowerCase()}") &&
            selectedVehicleInsuranceImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleInsuranceImageData] =
              uploadedVehicleInsuranceImages?.map((e) => e.toMap()).toList() ??
                  [];
        }

        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleImageData] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerCriticallyIll.toLowerCase()}") {
          data[RecordPtpRequestMapper.medicalReportImageData] =
              uploadMedicalReportsImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerInJail.toLowerCase()}") {
          data[RecordPtpRequestMapper.firData] =
              uploadedFIRImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerHasSubleasedTheVehicle.toLowerCase()}") {
          data[RecordPtpRequestMapper.notaryAgreementImageData] =
              uploadNotaryAgreementImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
                "${kVehicleSeizedByGovt.toLowerCase()}" ||
            selectSubDispositionEntity?.name.toLowerCase() ==
                "${kVehicleSeizedAgency.toLowerCase()}") {
          data[RecordPtpRequestMapper.vehicleSeizeImageData] =
              uploadGovtLetterImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerInterestedToSurrender.toLowerCase()}") {
          if (selectedSurrenderLetterImages.isNotEmpty) {
            data[RecordPtpRequestMapper.surrenderLetterData] =
                uploadedSurrenderLetterImages?.map((e) => e.toMap()).toList() ??
                    [];
          }
        }

        break;
      case RecordPtpWhichForm.customerNonContactableCall:
        data[RecordPtpRequestMapper.contactNo] = contactNumberText;
        break;
      case RecordPtpWhichForm.customerNonContactableVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.address] = contactFullAddress;
        if (selectSubDispositionEntity?.name == kDoorLocked) {
          data[RecordPtpRequestMapper.visitTypeProof] =
              selectProofOfVisitEntity?.name ?? "";
          if (selectProofOfVisitEntity?.name == kOther) {
            data[RecordPtpRequestMapper.mentionText] = mentionText ?? "";
          }
          data[RecordPtpRequestMapper.imageProofData] =
              uploadedProofOfImages?.map((e) => e.toMap()).toList() ?? [];
          data[RecordPtpRequestMapper.isVehicleSeen] =
              selectedVehicleSeenOption == kYes ? true : false;
          if (selectedVehicleSeenOption == kYes) {
            data[RecordPtpRequestMapper.vehicleIsWith] =
                selectVehicleWithEntity?.name ?? "";
            if (selectedVehicleImages.isNotEmpty) {
              data[RecordPtpRequestMapper.vehicleImageData] =
                  uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
            }
          }
        }
        if (selectSubDispositionEntity?.name == kCustomerNotAvailableAddress ||
            selectSubDispositionEntity?.name == kCustomerOutOFStation ||
            selectSubDispositionEntity?.name ==
                kCustomerNotTrackableAndVehicleTraceable ||
            selectSubDispositionEntity?.name ==
                kCustomerNotTraceableAndVehicleTraceable) {
          data[RecordPtpRequestMapper.isVehicleSeen] =
              selectedVehicleSeenOption == kYes ? true : false;
          if (selectedVehicleSeenOption == kYes) {
            data[RecordPtpRequestMapper.vehicleIsWith] =
                selectVehicleWithEntity?.name ?? "";
            if (selectedVehicleImages.isNotEmpty) {
              data[RecordPtpRequestMapper.vehicleImageData] =
                  uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
            }
          }
        }
        break;
      case RecordPtpWhichForm.paymentDoneByCustomerCall:
        break;
      case RecordPtpWhichForm.paymentDoneByCustomerVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data[RecordPtpRequestMapper.vehicleImageData] =
                uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        break;
      case RecordPtpWhichForm.sendPaymentLinkCall:
        if (quickPayData != null) {
          data[RecordPtpRequestMapper.quickPayData] = quickPayData!.toJson();
        }
        break;
      case RecordPtpWhichForm.sendPaymentLinkVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (quickPayData != null) {
          data[RecordPtpRequestMapper.quickPayData] = quickPayData!.toJson();
        }
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data[RecordPtpRequestMapper.vehicleImageData] =
                uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        break;
      case RecordPtpWhichForm.collectPaymentVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data[RecordPtpRequestMapper.vehicleImageData] =
                uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        List<Map<String, dynamic>> listTransactionDetails = [];
        transactionType?.forEach(
          (element) {
            Map<String, dynamic> transactionDetail = {
              RecordPtpRequestMapper.transactionTypeDesc: element.name,
              RecordPtpRequestMapper.transactionAmount: element.value,
            };
            listTransactionDetails.add(transactionDetail);
          },
        );
        if (listTransactionDetails.isNotEmpty) {
          data[RecordPtpRequestMapper.transactionDetails] =
              listTransactionDetails;
        }
        break;
      default:
        break;
    }
    return data;
  }

  Map<String, dynamic> toSmeJson() {
    RecordPtpWhichForm? whichCase = whichFormCase();
    Map<String, dynamic> data = {
      RecordPtpRequestMapper.hpaNo:
          allocatedAccountEntity?.loanAccountNumber ?? "",
      RecordPtpRequestMapper.contactMode:
          selectModeOfContact.toString().toUpperCase(),
      RecordPtpRequestMapper.disposition: selectDispositionEntity?.name ?? "",
      RecordPtpRequestMapper.dispositionSubmitDate:
          DateTimeHelper.getCurrentCreationDate(),
      RecordPtpRequestMapper.isSupervisor: isSupervisor,
      RecordPtpRequestMapper.allowLinkedLoanDisposition:
          allowLinkedLoanDisposition,
      RecordPtpRequestMapper.isSme: isSme,
    };
    data[RecordPtpRequestMapper.primaryContactNo] =
        CommonUtils.getPrimaryContactNumber(
      allocatedAccountEntity?.contactNumberList ?? [],
    );
    data[RecordPtpRequestMapper.isContactUnverified] = isContactUnverified;
    if (comments != null) {
      data[RecordPtpRequestMapper.comments] = comments;
    }
    if (allocatedAccountEntity?.customerEmail != null) {
      data[RecordPtpRequestMapper.customerEmail] =
          allocatedAccountEntity?.customerEmail?.trim();
    }
    if (allocatedAccountEntity?.clusterId != null) {
      data[RecordPtpRequestMapper.clusterId] =
          allocatedAccountEntity?.clusterId;
    }

    if (allocatedAccountEntity?.customerName != null &&
        allocatedAccountEntity?.customerName?.isNotEmpty == true) {
      data[RecordPtpRequestMapper.customerName] =
          allocatedAccountEntity?.customerName?.trim();
    } else if (allocatedAccountEntity?.accountName != null) {
      data[RecordPtpRequestMapper.customerName] =
          allocatedAccountEntity?.accountName.trim();
    }

    data[RecordPtpRequestMapper.allocatedUser] = userId;
    if (selectModeOfContact == kVisit) {
      data[RecordPtpRequestMapper.longitude] = longitude.toString();
      data[RecordPtpRequestMapper.latitude] = latitude.toString();
    }
    if (selectSubDispositionEntity?.name != null) {
      data[RecordPtpRequestMapper.subDisposition] =
          selectSubDispositionEntity?.name ?? "";
    }
    if (selectDispositionEntity?.actionCode != null &&
        (selectDispositionEntity?.actionCode ?? "").isNotEmpty) {
      data[RecordPtpRequestMapper.actionCode] =
          selectDispositionEntity?.actionCode ?? "";
    } else if (selectSubDispositionEntity?.actionCode != null) {
      data[RecordPtpRequestMapper.actionCode] =
          selectSubDispositionEntity?.actionCode ?? "";
    }

    data[RecordPtpRequestMapper.autoFollowupDays] =
        selectSubDispositionEntity?.autoFollowupDays;
    data[RecordPtpRequestMapper.autoFollowupUnpaid] =
        selectSubDispositionEntity?.autoFollowupUnpaid;
    data[RecordPtpRequestMapper.autoFollowupMonthEnd] =
        selectSubDispositionEntity?.autoFollowupMonthEnd;
    data[RecordPtpRequestMapper.enableSupervisorVisitFlag] =
        selectSubDispositionEntity?.enableSupervisorFlag;
    if (selectedSupervisorVisitStatus ?? false) {
      data[RecordPtpRequestMapper.enableSRVisit] =
          selectedSupervisorVisitStatus;
    }

    ContactNumberEntity? contactNumberEntity =
        allocatedAccountEntity?.contactNumberList?.firstWhereOrNull((element) =>
            element.type?.toLowerCase() == kPrimaryNumber.toLowerCase());
    if ((contactNumberEntity?.phoneNumber ?? "").isNotEmpty) {
      data[RecordPtpRequestMapper.contactNo] =
          contactNumberEntity?.phoneNumber.toString();
    }

    if (selectedPhoneIndex != -1 &&
        selectDispositionEntity?.name != kCustomerNonContactble) {
      ContactNumberEntity? invalidContactNumberEntity =
          allocatedAccountEntity?.contactNumberList?[selectedPhoneIndex ?? 0];
      if (invalidContactNumberEntity?.isInvalidContactNumber ?? false) {
        data[RecordPtpRequestMapper.isValidContactNumber] = true;
      }
    }
    switch (whichCase) {
      case RecordPtpWhichForm.promiseToPayCall:
        data[RecordPtpRequestMapper.ptpAmount] = amount?.toDouble();
        data[RecordPtpRequestMapper.ptpDate] =
            calenderDate?.replaceAll("/", "-");
        data[RecordPtpRequestMapper.time] = time;
        data[RecordPtpRequestMapper.address] = contactFullAddress;
        break;
      case RecordPtpWhichForm.promiseToPayWalkInBranchCall:
        data[RecordPtpRequestMapper.ptpAmount] = amount?.toDouble();
        data[RecordPtpRequestMapper.ptpDate] =
            calenderDate?.replaceAll("/", "-");
        break;
      case RecordPtpWhichForm.followupCall:
        data[RecordPtpRequestMapper.followUpDate] =
            calenderDate?.replaceAll("/", "-");
        data[RecordPtpRequestMapper.contactNo] = contactNumberText;
        break;
      case RecordPtpWhichForm.promiseToPayVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.ptpAmount] = amount?.toDouble();
        data[RecordPtpRequestMapper.ptpDate] =
            calenderDate?.replaceAll("/", "-");
        data[RecordPtpRequestMapper.time] = time;
        data[RecordPtpRequestMapper.address] = contactFullAddress;
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleImageData] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        break;
      case RecordPtpWhichForm.promiseToPayWalkInBranchVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.ptpAmount] = amount?.toDouble();
        data[RecordPtpRequestMapper.ptpDate] =
            calenderDate?.replaceAll("/", "-");
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleImageData] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        break;
      case RecordPtpWhichForm.followupVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.address] = contactFullAddress;
        data[RecordPtpRequestMapper.followUpDate] =
            calenderDate?.replaceAll("/", "-");
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleImageData] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        break;
      case RecordPtpWhichForm.willNotPayCall:
        break;
      case RecordPtpWhichForm.willNotPayVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        data[RecordPtpRequestMapper.isInsuranceClaimSeen] =
            selectedInsuranceClaimFormOption == kYes ? true : false;
        data[RecordPtpRequestMapper.isFIRSeen] =
            selectedHaveSeenFIROption == kYes ? true : false;
        if (selectSubDispositionEntity?.name == kInsuranceClaimPending) {
          if (selectedInsuranceClaimFormOption == kYes &&
              selectedInsuranceClaimFormImages.isNotEmpty) {
            data[RecordPtpRequestMapper.insuranceClaimFormImageData] =
                uploadedInsuranceClaimFormImages
                        ?.map((e) => e.toMap())
                        .toList() ??
                    [];
          }
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kWillNotPayVehicleTheftStolen.toLowerCase()}") {
          if (selectedHaveSeenFIROption == kYes &&
              selectedFIRImages.isNotEmpty) {
            data[RecordPtpRequestMapper.firData] =
                uploadedFIRImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        if ((selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kVehicleAccident.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kWillNotPayVehicleTheftStolen.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kInsuranceClaimRejected.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kInsuranceClaimPending.toLowerCase()}") &&
            selectedVehicleInsuranceImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleInsuranceImageData] =
              uploadedVehicleInsuranceImages?.map((e) => e.toMap()).toList() ??
                  [];
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleImageData] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
        }

        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerCriticallyIll.toLowerCase()}") {
          data[RecordPtpRequestMapper.medicalReportImageData] =
              uploadMedicalReportsImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerInJail.toLowerCase()}") {
          data[RecordPtpRequestMapper.firData] =
              uploadedFIRImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerHasSubleasedTheVehicle.toLowerCase()}") {
          data[RecordPtpRequestMapper.notaryAgreementImageData] =
              uploadNotaryAgreementImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
                "${kVehicleSeizedByGovt.toLowerCase()}" ||
            selectSubDispositionEntity?.name.toLowerCase() ==
                "${kVehicleSeizedAgency.toLowerCase()}") {
          data[RecordPtpRequestMapper.vehicleSeizeImageData] =
              uploadGovtLetterImages?.map((e) => e.toMap()).toList() ?? [];
        }
        break;
      case RecordPtpWhichForm.canNotPayCall:
        if (selectSubDispositionEntity?.name == kCustomerExpired) {
          if (selectedDeathCertificateImages.isNotEmpty) {
            data[RecordPtpRequestMapper.deathCertificateImageData] =
                uploadedDeathCertificateImages
                        ?.map((e) => e.toMap())
                        .toList() ??
                    [];
          }
        }
        break;
      case RecordPtpWhichForm.canNotPayVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        data[RecordPtpRequestMapper.isInsuranceClaimSeen] =
            selectedInsuranceClaimFormOption == kYes ? true : false;
        data[RecordPtpRequestMapper.isFIRSeen] =
            selectedHaveSeenFIROption == kYes ? true : false;
        if (selectSubDispositionEntity?.name == kInsuranceClaimPending) {
          if (selectedInsuranceClaimFormOption == kYes &&
              selectedInsuranceClaimFormImages.isNotEmpty) {
            data[RecordPtpRequestMapper.insuranceClaimFormImageData] =
                uploadedInsuranceClaimFormImages
                        ?.map((e) => e.toMap())
                        .toList() ??
                    [];
          }
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCanNotPayVehicleTheftStolen.toLowerCase()}") {
          if (selectedHaveSeenFIROption == kYes &&
              selectedFIRImages.isNotEmpty) {
            data[RecordPtpRequestMapper.firData] =
                uploadedFIRImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        if (selectSubDispositionEntity?.name == kCustomerExpired) {
          if (selectedDeathCertificateImages.isNotEmpty) {
            data[RecordPtpRequestMapper.deathCertificateImageData] =
                uploadedDeathCertificateImages
                        ?.map((e) => e.toMap())
                        .toList() ??
                    [];
          }
        }
        if ((selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kVehicleAccident.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kCanNotPayVehicleTheftStolen.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kInsuranceClaimRejected.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kInsuranceClaimPending.toLowerCase()}") &&
            selectedVehicleInsuranceImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleInsuranceImageData] =
              uploadedVehicleInsuranceImages?.map((e) => e.toMap()).toList() ??
                  [];
        }

        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          data[RecordPtpRequestMapper.vehicleImageData] =
              uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerCriticallyIll.toLowerCase()}") {
          data[RecordPtpRequestMapper.medicalReportImageData] =
              uploadMedicalReportsImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerInJail.toLowerCase()}") {
          data[RecordPtpRequestMapper.firData] =
              uploadedFIRImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerHasSubleasedTheVehicle.toLowerCase()}") {
          data[RecordPtpRequestMapper.notaryAgreementImageData] =
              uploadNotaryAgreementImages?.map((e) => e.toMap()).toList() ?? [];
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
                "${kVehicleSeizedByGovt.toLowerCase()}" ||
            selectSubDispositionEntity?.name.toLowerCase() ==
                "${kVehicleSeizedAgency.toLowerCase()}") {
          data[RecordPtpRequestMapper.vehicleSeizeImageData] =
              uploadGovtLetterImages?.map((e) => e.toMap()).toList() ?? [];
        }

        break;
      case RecordPtpWhichForm.customerNonContactableCall:
        data[RecordPtpRequestMapper.contactNo] = contactNumberText;
        break;
      case RecordPtpWhichForm.customerNonContactableVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.address] = contactFullAddress;
        if (selectSubDispositionEntity?.name == kDoorLocked) {
          data[RecordPtpRequestMapper.visitTypeProof] =
              selectProofOfVisitEntity?.name ?? "";
          if (selectProofOfVisitEntity?.name == kOther) {
            data[RecordPtpRequestMapper.mentionText] = mentionText ?? "";
          }
          data[RecordPtpRequestMapper.imageProofData] =
              uploadedProofOfImages?.map((e) => e.toMap()).toList() ?? [];
          data[RecordPtpRequestMapper.isVehicleSeen] =
              selectedVehicleSeenOption == kYes ? true : false;
          if (selectedVehicleSeenOption == kYes) {
            data[RecordPtpRequestMapper.vehicleIsWith] =
                selectVehicleWithEntity?.name ?? "";
            if (selectedVehicleImages.isNotEmpty) {
              data[RecordPtpRequestMapper.vehicleImageData] =
                  uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
            }
          }
        }
        if (selectSubDispositionEntity?.name == kCustomerNotAvailableAddress ||
            selectSubDispositionEntity?.name == kCustomerOutOFStation ||
            selectSubDispositionEntity?.name ==
                kCustomerNotTrackableAndVehicleTraceable ||
            selectSubDispositionEntity?.name ==
                kCustomerNotTraceableAndVehicleTraceable) {
          data[RecordPtpRequestMapper.isVehicleSeen] =
              selectedVehicleSeenOption == kYes ? true : false;
          if (selectedVehicleSeenOption == kYes) {
            data[RecordPtpRequestMapper.vehicleIsWith] =
                selectVehicleWithEntity?.name ?? "";
            if (selectedVehicleImages.isNotEmpty) {
              data[RecordPtpRequestMapper.vehicleImageData] =
                  uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
            }
          }
        }
        break;
      case RecordPtpWhichForm.paymentDoneByCustomerCall:
        break;
      case RecordPtpWhichForm.paymentDoneByCustomerVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data[RecordPtpRequestMapper.vehicleImageData] =
                uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        break;
      case RecordPtpWhichForm.sendPaymentLinkCall:
        if (quickPayData != null) {
          data[RecordPtpRequestMapper.quickPayData] = quickPayData!.toJson();
        }
        break;
      case RecordPtpWhichForm.sendPaymentLinkVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (quickPayData != null) {
          data[RecordPtpRequestMapper.quickPayData] = quickPayData!.toJson();
        }
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data[RecordPtpRequestMapper.vehicleImageData] =
                uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        break;
      case RecordPtpWhichForm.collectPaymentVisit:
        data[RecordPtpRequestMapper.personContacted] =
            selectPersonContactedEntity?.name ?? "";
        data[RecordPtpRequestMapper.isVehicleSeen] =
            selectedVehicleSeenOption == kYes ? true : false;
        if (selectedVehicleSeenOption == kYes) {
          data[RecordPtpRequestMapper.vehicleIsWith] =
              selectVehicleWithEntity?.name ?? "";
          if (selectedVehicleImages.isNotEmpty) {
            data[RecordPtpRequestMapper.vehicleImageData] =
                uploadedVehicleImages?.map((e) => e.toMap()).toList() ?? [];
          }
        }
        List<Map<String, dynamic>> listTransactionDetails = [];
        transactionType?.forEach(
          (element) {
            Map<String, dynamic> transactionDetail = {
              RecordPtpRequestMapper.transactionTypeDesc: element.name,
              RecordPtpRequestMapper.transactionAmount: element.value,
            };
            listTransactionDetails.add(transactionDetail);
          },
        );
        if (listTransactionDetails.isNotEmpty) {
          data[RecordPtpRequestMapper.transactionDetails] =
              listTransactionDetails;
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
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kWillNotPayVehicleTheftStolen.toLowerCase()}") {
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
        if ((selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kVehicleAccident.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kWillNotPayVehicleTheftStolen.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kInsuranceClaimRejected.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kInsuranceClaimPending.toLowerCase()}") &&
            selectedVehicleInsuranceImages.isNotEmpty) {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedVehicleInsuranceImages,
              uploadMediaType: UploadMediaType.vehicleInsuranceImages));
        }

        if (selectSubDispositionEntity?.name == kCustomerCriticallyIll) {
          if (selectedMedicalReportsImages.isNotEmpty) {
            uploadFiles.add(UploadMediaS3Model(
                mediaFilesList: selectedMedicalReportsImages,
                uploadMediaType: UploadMediaType.medicalReportImages));
          }
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerInJail.toLowerCase()}") {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedFIRImages,
              uploadMediaType: UploadMediaType.firImage));
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerHasSubleasedTheVehicle.toLowerCase()}") {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedNotaryAgreementImages,
              uploadMediaType: UploadMediaType.notaryAgreementImages));
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
                "${kVehicleSeizedByGovt.toLowerCase()}" ||
            selectSubDispositionEntity?.name.toLowerCase() ==
                "${kVehicleSeizedAgency.toLowerCase()}") {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedGovtLetterImages,
              uploadMediaType: UploadMediaType.govtLetterImage));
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
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCanNotPayVehicleTheftStolen.toLowerCase()}") {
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

        if (selectSubDispositionEntity?.name ==
            kCustomerInterestedToSurrender) {
          if (selectedSurrenderLetterImages.isNotEmpty) {
            uploadFiles.add(UploadMediaS3Model(
                mediaFilesList: selectedSurrenderLetterImages,
                uploadMediaType: UploadMediaType.surrenderLetterImages));
          }
        }

        if (selectSubDispositionEntity?.name.toLowerCase() ==
            kCustomerCriticallyIll.toLowerCase()) {
          if (selectedMedicalReportsImages.isNotEmpty) {
            uploadFiles.add(UploadMediaS3Model(
                mediaFilesList: selectedMedicalReportsImages,
                uploadMediaType: UploadMediaType.medicalReportImages));
          }
        }

        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerInJail.toLowerCase()}") {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedFIRImages,
              uploadMediaType: UploadMediaType.firImage));
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
            "${kCustomerHasSubleasedTheVehicle.toLowerCase()}") {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedNotaryAgreementImages,
              uploadMediaType: UploadMediaType.notaryAgreementImages));
        }
        if (selectSubDispositionEntity?.name.toLowerCase() ==
                "${kVehicleSeizedByGovt.toLowerCase()}" ||
            selectSubDispositionEntity?.name.toLowerCase() ==
                "${kVehicleSeizedAgency.toLowerCase()}") {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedGovtLetterImages,
              uploadMediaType: UploadMediaType.govtLetterImage));
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedVehicleImages,
              uploadMediaType: UploadMediaType.vehicleImage));
        }

        if ((selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kVehicleAccident.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kCanNotPayVehicleTheftStolen.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kInsuranceClaimRejected.toLowerCase()}" ||
                selectSubDispositionEntity?.name.toLowerCase() ==
                    "${kInsuranceClaimPending.toLowerCase()}") &&
            selectedVehicleInsuranceImages.isNotEmpty) {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedVehicleInsuranceImages,
              uploadMediaType: UploadMediaType.vehicleInsuranceImages));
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
                kCustomerNotTrackableAndVehicleTraceable ||
            selectSubDispositionEntity?.name ==
                kCustomerNotTraceableAndVehicleTraceable) {
          if (selectedVehicleImages.isNotEmpty) {
            uploadFiles.add(UploadMediaS3Model(
                mediaFilesList: selectedVehicleImages,
                uploadMediaType: UploadMediaType.vehicleImage));
          }
        }
        break;
      case RecordPtpWhichForm.customerReadySettleCall:
        if (selectedConsentLetterImages.isNotEmpty) {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedConsentLetterImages,
              uploadMediaType: UploadMediaType.consentLetterImages));
        }
        break;
      case RecordPtpWhichForm.customerReadySettleVisit:
        if (selectedConsentLetterImages.isNotEmpty) {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedConsentLetterImages,
              uploadMediaType: UploadMediaType.consentLetterImages));
        }
        if (selectedVehicleSeenOption == kYes &&
            selectedVehicleImages.isNotEmpty) {
          uploadFiles.add(UploadMediaS3Model(
              mediaFilesList: selectedVehicleImages,
              uploadMediaType: UploadMediaType.vehicleImage));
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
        case UploadMediaType.vehicleInsuranceImages:
          uploadedVehicleInsuranceImages = element.value;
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
        case UploadMediaType.consentLetterImages:
          uploadedConsentLetterImages = element.value;
          break;
        case UploadMediaType.medicalReportImages:
          uploadMedicalReportsImages = element.value;
          break;
        case UploadMediaType.notaryAgreementImages:
          uploadNotaryAgreementImages = element.value;
          break;
        case UploadMediaType.surrenderLetterImages:
          uploadedSurrenderLetterImages = element.value;
          break;
        case UploadMediaType.govtLetterImage:
          uploadGovtLetterImages = element.value;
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
