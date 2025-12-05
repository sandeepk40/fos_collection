import "../../../../core/collection_enums.dart";
import "../../../../core/constants/app_strings.dart";
import "../presentation/bloc/record_ptp_bloc.dart";

class DispositionUtils {
  static PTPMoMFields getPtpMomFieldNames(String name) {
    switch (name) {
      case kAmount:
        return PTPMoMFields.amount;
      case kPtpDate:
        return PTPMoMFields.ptpDate;
      case kTime:
        return PTPMoMFields.time;
      case kChooseAddress:
        return PTPMoMFields.chooseAddress;
      case kAddComments:
        return PTPMoMFields.addComment;
      case kHaveYouSeenVehicle:
        return PTPMoMFields.haveYouSeenVehicle;
      case kConatctNumber:
        return PTPMoMFields.contactNumber;
      case kPleaseMention:
        return PTPMoMFields.pleaseMention;
      case kImageProof:
        return PTPMoMFields.imageProof;
      case kRequestSuperVisorVisit:
        return PTPMoMFields.superVisorVisit;
      case kProofOfVisitType:
        return PTPMoMFields.proofOfVisitType;
      case kSeenInsuranceClaimForm:
        return PTPMoMFields.haveYouSeenInsuranceClaimForm;
      case kHaveYouSeenFIR:
        return PTPMoMFields.haveYouSeenFIR;
      case kDeathCertificate:
        return PTPMoMFields.deathCertificate;
      case kVehicleInsurance:
        return PTPMoMFields.vehicleInsurance;
      case kConsentLetter:
        return PTPMoMFields.consentLetter;
      case kCustomerCriticallyIll:
        return PTPMoMFields.medicalReport;
      case kCustomerHasSubleasedTheVehicle:
        return PTPMoMFields.notaryAgreement;
      case kVehicleSeizedByGovt:
        return PTPMoMFields.govtLetterForVehicleSeize;
      case kCustomerInJail:
        return PTPMoMFields.fir;
      case kCustomerInterestedToSurrender:
        return PTPMoMFields.surrenderLetter;
      default:
        return PTPMoMFields.none;
    }
  }

  static SuperVisorVisitStatusTypes getSuperVisorStatusType(String type) {
    switch (type) {
      case kSuperVisorStatusDisable:
        return SuperVisorVisitStatusTypes.disable;
      case kSuperVisorStatusEnable:
        return SuperVisorVisitStatusTypes.enable;
      default:
        return SuperVisorVisitStatusTypes.hide;
    }
  }

  static CustomerTraceableStatusTypes getCustomerTraceableStatus(String type) {
    switch (type) {
      case kCustomerNotTraceableStatus:
        return CustomerTraceableStatusTypes.customerNotTraceable;
      default:
        return CustomerTraceableStatusTypes.customerTraceable;
    }
  }

  static List<String> getControlsList(String key, RecordPtpDataState state) {
    Map<String, dynamic> uiControls = recordPTPUIControlsList(state);
    return uiControls[key]?.cast<String>() ?? [];
  }

  static List<String> getControllerListWithSubDisposition(
      String key, String subDisposition, String proofOfVisit) {
    Map<String, dynamic> uiControls =
        getMappingValues(subDisposition, proofOfVisit);
    return uiControls[key]?.cast<String>() ?? [];
  }

  static String getRecordPTPButtonTitle(String disposition) {
    switch (disposition) {
      case kPaymentDoneByCustomer:
        return kViewSOA;
      case kSendPaymentLink:
      case kCollectPayment:
        return kProceed;
      default:
        return kSubmit;
    }
  }

  static Map<String, dynamic> recordPTPUIControlsList(
      RecordPtpDataState state) {
    final Map<String, dynamic> uiControls = <String, dynamic>{};
    uiControls[kPromiseToPay + kCallText] = [
      kAmount,
      kPtpDate,
      kTime,
      kChooseAddress,
      kAddComments,
      kRequestSuperVisorVisit,
    ];
    if ((state.recordPtpEntity?.selectModeOfContact == kVisit &&
            state.recordPtpEntity?.selectDispositionEntity?.name ==
                kPromiseToPay &&
            state.recordPtpEntity?.allocatedAccountEntity?.contractStatus ==
                kDL) ||
        (state.recordPtpEntity?.selectModeOfContact == kVisit &&
            state.recordPtpEntity?.selectDispositionEntity?.name ==
                kPromiseToPay &&
            (state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ==
                    kRepossessionAndPoliceIntimation ||
                state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ==
                    kRepossessionPostIntimationToCustomer ||
                state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ==
                    kRepossessionVehicleDisposed ||
                state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ==
                    kSurrenderRepossessionAndPoliceIntimation ||
                state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ==
                    kSurrenderPostIntimationToCustomer ||
                state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ==
                    kSurrenderVehicleDisposed))) {
      uiControls[kPromiseToPay + kVisitText] = [
        kAmount,
        kPtpDate,
        kTime,
        kChooseAddress,
        kAddComments,
        kRequestSuperVisorVisit,
      ];
    } else {
      uiControls[kPromiseToPay + kVisitText] = [
        kAmount,
        kPtpDate,
        kTime,
        kChooseAddress,
        kAddComments,
        kRequestSuperVisorVisit,
        kHaveYouSeenVehicle,
      ];
    }
    uiControls[kPromiseToPayBranch + kCallText] = [
      kAmount,
      kPtpDate,
      kAddComments,
      kRequestSuperVisorVisit,
    ];
    uiControls[kPromiseToPayBranch + kVisitText] = [
      kAmount,
      kPtpDate,
      kAddComments,
      kRequestSuperVisorVisit,
      kHaveYouSeenVehicle,
    ];

    uiControls[kFollowUp + kCallText] = [
      kPtpDate,
      kConatctNumber,
      kAddComments,
      kRequestSuperVisorVisit,
    ];
    uiControls[kFollowUp + kVisitText] = [
      kChooseAddress,
      kPtpDate,
      kAddComments,
      kRequestSuperVisorVisit,
      kHaveYouSeenVehicle,
    ];

    uiControls[kCustomerReadyToSettle + kCallText] = [
      kAddComments,
      kRequestSuperVisorVisit,
      kConsentLetter,
    ];

    uiControls[kCustomerReadyToSettle + kVisitText] = [
      kAddComments,
      kRequestSuperVisorVisit,
      kConsentLetter,
      kHaveYouSeenVehicle,
    ];
    return uiControls;
  }

  static Map<String, dynamic> getMappingValues(
      String subDisposition, String proofOfVisit) {
    final Map<String, dynamic> uiControls = <String, dynamic>{};

    uiControls[kCanNotPay + kCallText] = [
      kAddComments,
      kRequestSuperVisorVisit,
    ];
    uiControls[kWillNotPay + kCallText] = [
      kAddComments,
      kRequestSuperVisorVisit,
    ];
    uiControls[kWillNotPay + kVisitText] = [
      kAddComments,
      kRequestSuperVisorVisit,
      kHaveYouSeenVehicle,
    ];
    uiControls[kCanNotPay + kVisitText] = [
      kAddComments,
      kRequestSuperVisorVisit,
      kHaveYouSeenVehicle,
    ];

    uiControls[kCustomerNonContactble + kCallText] = [
      kConatctNumber,
      kAddComments,
      kRequestSuperVisorVisit,
    ];

    uiControls[kCustomerNonContactble + kVisitText] = [
      kChooseAddress,
      kAddComments,
      kRequestSuperVisorVisit,
    ];

    uiControls[kPaymentDoneByCustomer + kCallText] = [
      kAddComments,
    ];

    uiControls[kPaymentDoneByCustomer + kVisitText] = [
      kAddComments,
      kHaveYouSeenVehicle,
    ];

    uiControls[kCollectPayment + kVisitText] = [
      kAddComments,
      kHaveYouSeenVehicle,
    ];

    uiControls[kSendPaymentLink + kCallText] = [
      kAddComments,
    ];

    uiControls[kSendPaymentLink + kVisitText] = [
      kAddComments,
      kHaveYouSeenVehicle,
    ];

    if (subDisposition == kCustomerExpired) {
      uiControls[kCanNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kDeathCertificate,
        kHaveYouSeenVehicle,
      ];

      uiControls[kCanNotPay + kCallText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kDeathCertificate,
      ];
    }

    if (subDisposition.toLowerCase() ==
        "${kWillNotPayVehicleTheftStolen.toLowerCase()}") {
      uiControls[kWillNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kHaveYouSeenFIR,
        kVehicleInsurance,
      ];

      uiControls[kCanNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kHaveYouSeenFIR,
        kVehicleInsurance,
      ];
    }

    if (subDisposition.toLowerCase() == "${kVehicleAccident.toLowerCase()}" ||
        subDisposition.toLowerCase() ==
            "${kInsuranceClaimRejected.toLowerCase()}") {
      uiControls[kWillNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kVehicleInsurance,
        kHaveYouSeenVehicle,
      ];

      uiControls[kCanNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kVehicleInsurance,
        kHaveYouSeenVehicle,
      ];
    }
    if (subDisposition.toLowerCase() ==
        "${kCustomerCriticallyIll.toLowerCase()}") {
      uiControls[kWillNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kCustomerCriticallyIll,
        kHaveYouSeenVehicle,
      ];

      uiControls[kCanNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kCustomerCriticallyIll,
        kHaveYouSeenVehicle,
      ];
    }

    if (subDisposition.toLowerCase() == "${kCustomerInJail.toLowerCase()}") {
      uiControls[kWillNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kCustomerInJail,
        kHaveYouSeenVehicle,
      ];

      uiControls[kCanNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kCustomerInJail,
        kHaveYouSeenVehicle,
      ];
    }

    if (subDisposition.toLowerCase() ==
        "${kCustomerInterestedToSurrender.toLowerCase()}") {
      uiControls[kCanNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kCustomerInterestedToSurrender,
        kHaveYouSeenVehicle,
      ];
    }

    if (subDisposition.toLowerCase() ==
        "${kCustomerHasSubleasedTheVehicle.toLowerCase()}") {
      uiControls[kWillNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kCustomerHasSubleasedTheVehicle,
        kHaveYouSeenVehicle,
      ];

      uiControls[kCanNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kCustomerHasSubleasedTheVehicle,
        kHaveYouSeenVehicle,
      ];
    }

    if (subDisposition.toLowerCase() == kVehicleSeizedByGovt.toLowerCase() ||
        subDisposition.toLowerCase() == kVehicleSeizedAgency.toLowerCase()) {
      uiControls[kWillNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kVehicleSeizedByGovt
      ];

      uiControls[kCanNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kVehicleSeizedByGovt
      ];
    }

    if (subDisposition == kInsuranceClaimPending) {
      uiControls[kWillNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kVehicleInsurance,
        kSeenInsuranceClaimForm,
        kHaveYouSeenVehicle,
      ];
      uiControls[kCanNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kVehicleInsurance,
        kSeenInsuranceClaimForm,
        kHaveYouSeenVehicle,
      ];
    }

    if (subDisposition == kCustomerOutOFStation ||
        subDisposition == kCustomerNotAvailableAddress ||
        subDisposition == kCustomerNotTrackableAndVehicleTraceable ||
        subDisposition == kCustomerNotTraceableAndVehicleTraceable) {
      uiControls[kCustomerNonContactble + kVisitText] = [
        kChooseAddress,
        kAddComments,
        kRequestSuperVisorVisit,
        kHaveYouSeenVehicle,
      ];
    }

    if (subDisposition == kDoorLocked) {
      uiControls[kCustomerNonContactble + kVisitText] = [
        kChooseAddress,
        kAddComments,
        kRequestSuperVisorVisit,
        kProofOfVisitType,
        kImageProof,
        kHaveYouSeenVehicle,
      ];
    }
    if (subDisposition == kDoorLocked && proofOfVisit == kOther) {
      uiControls[kCustomerNonContactble + kVisitText] = [
        kChooseAddress,
        kAddComments,
        kRequestSuperVisorVisit,
        kProofOfVisitType,
        kPleaseMention,
        kImageProof,
        kHaveYouSeenVehicle,
      ];
    }
    return uiControls;
  }
}
