import "dart:async";
import "dart:convert";
import "dart:ffi";
import "dart:io";
import "dart:typed_data";
import "package:flutter/material.dart";
import "package:geolocator/geolocator.dart";
import "package:network/utils/connectivity_info.dart";
import "../../features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../features/common/user/domain/entities/user_info_entity.dart";
import "../extensions/collection_localization_extension.dart";
import "date_time_helper.dart";
import "package:storage/storage_manager.dart";

import "../../features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "../../features/disposition/record_ptp/presentation/bloc/record_ptp_bloc.dart";
import "../constants/app_constants.dart";
import "../constants/app_strings.dart";

import "package:image_picker/image_picker.dart";

import "../collection_enums.dart";

import "package:intl/intl.dart";

class CommonUtils {
  static RiskType getRiskType(String riskRating) {
    switch (riskRating.toLowerCase()) {
      case AllocatedAccountsConstants.kVeryLowRisk:
        return RiskType.veryLowRisk;
      case AllocatedAccountsConstants.kLowRisk:
        return RiskType.lowRisk;
      case AllocatedAccountsConstants.kMediumRisk:
        return RiskType.mediumRisk;
      case AllocatedAccountsConstants.kHighRisk:
        return RiskType.highRisk;
      case AllocatedAccountsConstants.kVeryHighRisk:
        return RiskType.veryHighRisk;
      default:
        return RiskType.none;
    }
  }

  static ViewPayInSlipType getViewPayInSlipType(String type) {
    switch (type) {
      case kAll:
        return ViewPayInSlipType.all;
      case kCreated:
        return ViewPayInSlipType.created;
      case kRejected:
        return ViewPayInSlipType.rejected;
      case kPending:
        return ViewPayInSlipType.pending;
      case kCompleted:
        return ViewPayInSlipType.completed;
      default:
        return ViewPayInSlipType.all;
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

  static Future<String> getLastSyncDate(Storage localStorage) async {
    DateTime? lastSyncDate =
        await localStorage.getItem(key: LocalStorageKey.lastAllocAccSyncDate);
    if (lastSyncDate != null) {
      String period = lastSyncDate.hour < 12 ? "AM" : "PM";
      int hourIn12HourFormat = 0;
      if (lastSyncDate.hour > 0) {
        hourIn12HourFormat = lastSyncDate.hour > 12
            ? lastSyncDate.hour - 12
            : lastSyncDate.hour == 0
                ? 12
                : lastSyncDate.hour;
      }
      String formattedHour = hourIn12HourFormat.toString().padLeft(2, "0");
      String formattedMinute = lastSyncDate.minute.toString().padLeft(2, "0");
      return "${DateFormat(DateTimeHelper.dateFormat_ddMMMyyyy).format(lastSyncDate)} | $formattedHour:$formattedMinute $period";
    } else {
      return "";
    }
  }

  static List<String> convertImagesToBase64(List<XFile?>? listXFiles) {
    List<String> listImages = [];
    if (listXFiles != null && listXFiles.isNotEmpty) {
      for (var xfile in listXFiles) {
        listImages.add(getImageToBase64(xfile));
      }
    }
    return listImages;
  }

  static String getImageToBase64(XFile? xfile) {
    if (xfile != null) {
      try {
        List<int> imageBytes = File(xfile.path).readAsBytesSync();
        return base64Encode(imageBytes);
      } catch (e) {
        return "";
      }
    }
    return "";
  }

  static String formatAmountWithCommas(double amount) {
    return (NumberFormat.currency(locale: "en_IN", symbol: "₹").format(amount))
        .replaceAll(".00", "");
  }

  static String getFileExtension(String fileName) {
    return "${fileName.split('.').last}";
  }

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
      default:
        return PTPMoMFields.none;
    }
  }

  static List<String> getFieldsHistoryDetails(
      String modeofContact, String disposition, String subDisposition) {
    if (modeofContact.toLowerCase() == kVisit.toLowerCase()) {
      return getFieldsVisit(disposition, subDisposition);
    } else {
      return getFieldsCall(disposition, subDisposition);
    }
  }

  static List<String> getFieldsCall(String disposition, String subDisposition) {
    final List<String> uiControlsFields = [];
    uiControlsFields.add(kDisposition);
    if (disposition == kPromiseToPay ||
        disposition == kPromiseToPayBranch ||
        disposition == kFollowUp) {
      if (disposition == kPromiseToPay) {
        uiControlsFields.add(kAmount);
        uiControlsFields.add(kPtpDate);
        uiControlsFields.add(kTime);
        uiControlsFields.add(kChooseAddress);
      }
      if (disposition == kPromiseToPayBranch) {
        uiControlsFields.add(kAmount);
        uiControlsFields.add(kPtpDate);
      }
      if (disposition == kFollowUp) {
        uiControlsFields.add(kPtpDate);
        uiControlsFields.add(kConatctNumber);
      }
      uiControlsFields.add(kAddComments);
      uiControlsFields.add(kRequestSuperVisorVisit);
    } else {
      uiControlsFields.add(kSubDisposition);

      if (subDisposition == kCustomerExpired) {
        uiControlsFields.add(kRequestSuperVisorVisit);
        uiControlsFields.add(kDeathCertificateText);
      }
      uiControlsFields.add(kAddComments);
    }
    if (subDisposition == kCanNotPay ||
        subDisposition == kWillNotPay ||
        subDisposition == kCustomerNonContactble) {
      uiControlsFields.add(kRequestSuperVisorVisit);
    }
    return uiControlsFields;
  }

  static List<String> getFieldsVisit(
      String disposition, String subDisposition) {
    final List<String> uiControlsFields = [];
    uiControlsFields.add(kPersonContacted);
    uiControlsFields.add(kDisposition);
    if (disposition == kPromiseToPay ||
        disposition == kPromiseToPayBranch ||
        disposition == kFollowUp) {
      if (disposition == kPromiseToPay) {
        uiControlsFields.add(kAmount);
        uiControlsFields.add(kPtpDate);
        uiControlsFields.add(kTime);
        uiControlsFields.add(kChooseAddress);
      }
      if (disposition == kPromiseToPayBranch) {
        uiControlsFields.add(kAmount);
        uiControlsFields.add(kPtpDate);
      }
      if (disposition == kFollowUp) {
        uiControlsFields.add(kPtpDate);
        uiControlsFields.add(kChooseAddress);
      }
      uiControlsFields.add(kAddComments);
      uiControlsFields.add(kRequestSuperVisorVisit);
      uiControlsFields.add(kHaveYouSeenVehicle);
    } else {
      uiControlsFields.add(kSubDisposition);
      if (disposition == kCustomerNonContactble) {
        uiControlsFields.add(kChooseAddress);
      }
      uiControlsFields.add(kAddComments);

      if (subDisposition == kCanNotPay ||
          subDisposition == kWillNotPay ||
          subDisposition == kCustomerNonContactble) {
        uiControlsFields.add(kRequestSuperVisorVisit);
      }

      if (subDisposition == kDoorLocked) {
        uiControlsFields.add(kProofOfVisitType);
        uiControlsFields.add(kImageProof);
      }

      if (subDisposition == kCustomerExpired) {
        uiControlsFields.add(kRequestSuperVisorVisit);
        uiControlsFields.add(kDeathCertificateText);
      }
      if (subDisposition == kInsuranceClaimPending) {
        uiControlsFields.add(kSeenInsuranceClaimForm);
      }
      if (subDisposition != kVehicleSeized ||
          subDisposition != kCustomerNonContactble ||
          subDisposition != kCustomerShifted ||
          subDisposition != kVehicleTheftStolen) {
        uiControlsFields.add(kHaveYouSeenVehicle);
      }

      if (disposition == kWillNotPay && subDisposition == kVehicleTheftStolen) {
        uiControlsFields.add(kHaveYouSeenFIR);
      }

      if (disposition == kCanNotPay && subDisposition == kVehicleTheftStolen) {
        uiControlsFields.add(kHaveYouSeenVehicle);
      }
    }
    return uiControlsFields;
  }

  static Map<String, dynamic> recordPTPUIControlsList(
      String selectModeOfContact,
      String selectDispositionEntity,
      String contractStatus,
      String repoStatus) {
    final Map<String, dynamic> uiControls = <String, dynamic>{};
    uiControls[kPromiseToPay + kCallText] = [
      kAmount,
      kPtpDate,
      kTime,
      kChooseAddress,
      kAddComments,
      kRequestSuperVisorVisit,
    ];
    if ((selectModeOfContact == kVisit &&
            selectDispositionEntity == kPromiseToPay &&
            contractStatus == kDL) ||
        (selectModeOfContact == kVisit &&
            selectDispositionEntity == kPromiseToPay &&
            (repoStatus == kRepossessionAndPoliceIntimation ||
                repoStatus == kRepossessionPostIntimationToCustomer ||
                repoStatus == kRepossessionVehicleDisposed ||
                repoStatus == kSurrenderRepossessionAndPoliceIntimation ||
                repoStatus == kSurrenderPostIntimationToCustomer ||
                repoStatus == kSurrenderVehicleDisposed))) {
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

    if (subDisposition == kVehicleSeized ||
        subDisposition == kVehicleSeizedAgency) {
      uiControls[kWillNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
      ];

      uiControls[kCanNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
      ];
    }

    if (subDisposition == kVehicleTheftStolen) {
      uiControls[kWillNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kHaveYouSeenFIR,
      ];

      uiControls[kCanNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kHaveYouSeenFIR,
      ];
    }

    if (subDisposition == kInsuranceClaimPending) {
      uiControls[kWillNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
        kSeenInsuranceClaimForm,
        kHaveYouSeenVehicle,
      ];
      uiControls[kCanNotPay + kVisitText] = [
        kAddComments,
        kRequestSuperVisorVisit,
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

  static void showSnackBar(String message, BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Padding(
          padding: const EdgeInsets.all(2.0),
          child: Text(
            message,
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(color: Colors.white),
          ),
        ),
      ),
    );
  }

  static List<String> getDenominationList() {
    return ["500", "200", "100", "50", "20", "10", "5", "2", "1"];
  }

  static Future<bool> getNetworkStatus() async {
    return NetworkConnectivityInfo().isConnected();
  }

  static List<String> getControlsList(String key, RecordPtpDataState state) {
    Map<String, dynamic> uiControls = recordPTPUIControlsList(
        state.recordPtpEntity?.selectModeOfContact ?? "",
        state.recordPtpEntity?.selectDispositionEntity?.name ?? "",
        state.recordPtpEntity?.allocatedAccountEntity?.contractStatus ?? "",
        state.recordPtpEntity?.allocatedAccountEntity?.repoStatus ?? "");
    return uiControls[key]?.cast<String>() ?? [];
  }

  static List<String> getControlsListView(
      String key,
      String? selectModeOfContact,
      String? selectDispositionEntity,
      String? contractStatus,
      String? repoStatus) {
    Map<String, dynamic> uiControls = recordPTPUIControlsList(
        selectModeOfContact ?? "",
        selectDispositionEntity ?? "",
        contractStatus ?? "",
        repoStatus ?? "");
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
        return kProceed;
      case kCollectPayment:
        return kProceed;
      default:
        return kSubmit;
    }
  }

  static double convertAmount(String amount) {
    return (double.parse(amount.substring(2).replaceAll(",", "")));
  }

  static double getDropDownWidth(BuildContext context) {
    return MediaQuery.of(context).size.width - 80;
  }

  static int getTransactionCode(
      {required String type, required String accountType}) {
    Map<String, int> autoFinDataMap = {
      "CHEQUE RETURN CHARGES": 150,
      "LEGAL CHARGES": 211,
      "VEHICLE RELEASE CHARGES": 258,
      "INSTALLMENT AMOUNT": 27,
      "AIC": 5,
      "CASH HANDLING CHARGES": 0,
      "TRAVEL DEBT": 123,
      "MLS": 39,
      "MAS": 0,
      "MOTOR": 0,
    };

    Map<String, int> finOneDataMap = {
      "TRAVEL DEBT": 0,
      "MLS": 0,
      "MAS": 0,
      "MOTOR": 0,
      "TOTAL OVERDUE AMOUNT": 9,
    };
    return accountType == kAutofin
        ? autoFinDataMap[type.toUpperCase()] ?? -1
        : finOneDataMap[type.toUpperCase()] ?? -1;
  }

  static double computeTotalOverDueAmount(RecordPtpEntity? recordPtpEntity) {
    try {
      return convertAmount(
              recordPtpEntity?.allocatedAccountEntity?.amount ?? "0") +
          (recordPtpEntity?.allocatedAccountEntity?.aic ?? 0) +
          (recordPtpEntity?.allocatedAccountEntity?.currentDemand ?? 0) +
          (recordPtpEntity?.allocatedAccountEntity?.legalCharges ?? 0) +
          (recordPtpEntity?.allocatedAccountEntity?.chequeReturnCharges ?? 0) +
          (recordPtpEntity?.allocatedAccountEntity?.vehicleReleaseCharges ??
              0) +
          (recordPtpEntity?.allocatedAccountEntity?.cashHandlingCharges ?? 0);
    } catch (error) {
      return 0;
    }
  }

  static Uint8List convertBase64ToImage(String base64String) {
    return Base64Decoder().convert(base64String.split(",").last);
  }

  static Future<Position?> getCurrentPosition() async {
    final hasPermission = await handleLocationPermission();
    if (!hasPermission) return null;
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    return position;
  }

  static Future<bool> handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return false;
    }
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return false;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      return false;
    }
    return true;
  }

  static String appendLeadingSpace(String? text) {
    if (text != null && text.isNotEmpty) {
      return " $text";
    }
    return "";
  }

  static Uint8List uint8ListFromBase64String(String base64String) {
    return base64Decode(base64String);
  }
}
