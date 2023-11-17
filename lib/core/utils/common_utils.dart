import "dart:convert";
import "dart:io";

import "package:fos_collection/core/constants/app_strings.dart";
import "package:image_picker/image_picker.dart";

import "../collection_enums.dart";
import "../../features/allocated_accounts/allocated_accounts_constants.dart";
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

  static List<String> convertImagesToBase64(List<XFile?>? listXFiles){
    List<String> listImages = [];
    if(listXFiles != null && listXFiles.isNotEmpty) {
      for (var xfile in listXFiles) {
        if(xfile!=null) {
          try {
            List<int> imageBytes = File(xfile.path).readAsBytesSync();
            String base64String = base64Encode(imageBytes);
            listImages.add(base64String);
          } catch(e){
            listImages.add("");
          }
        }
      }
    }
    return listImages;
  }

  static String formatAmountWithCommas(double amount) {
    return (NumberFormat.currency(locale: "en_IN", symbol: "₹").format(amount))
        .replaceAll(".00", "");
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
      case kVehicleWith:
        return PTPMoMFields.vehicleWith;
      case kVehicleImage:
        return PTPMoMFields.vehicleImage;
      case kConatctNumber:
        return PTPMoMFields.contactNumber;
      case kSubDisposition:
        return PTPMoMFields.subDisposition;
      case kPleaseMention:
        return PTPMoMFields.pleaseMention;
      case kImageProof:
        return PTPMoMFields.imageProof;
      case kRequestSuperVisorVisit:
        return PTPMoMFields.superVisorVisit;
      case kProofOfVisitType:
        return PTPMoMFields.proofOfVisitType;
      default:
        return PTPMoMFields.none;
    }
  }

  static Map<String, dynamic> recordPTPUIControlsList() {
    final Map<String, dynamic> uiControls = Map<String, dynamic>();
    uiControls[kPromiseToPay + kCallText] = [
      kAmount,
      kPtpDate,
      kTime,
      kChooseAddress,
      kAddComments
    ];
    uiControls[kPromiseToPay + kVisitText] = [
      kAmount,
      kPtpDate,
      kTime,
      kChooseAddress,
      kAddComments,
      kHaveYouSeenVehicle,
      kVehicleWith,
      kVehicleImage
    ];
    uiControls[kPromiseToPayBranch + kCallText] = [
      kAmount,
      kPtpDate,
      kAddComments
    ];
    uiControls[kPromiseToPayBranch + kVisitText] = [
      kAmount,
      kPtpDate,
      kAddComments,
      kHaveYouSeenVehicle,
      kVehicleWith,
      kVehicleImage
    ];

    uiControls[kFollowUp + kCallText] = [
      kPtpDate,
      kConatctNumber,
      kAddComments
    ];
    uiControls[kFollowUp + kVisitText] = [
      kChooseAddress,
      kPtpDate,
      kAddComments,
      kHaveYouSeenVehicle,
      kVehicleWith,
      kVehicleImage
    ];

    uiControls[kCustomerNonContactble + kCallText] = [
      kConatctNumber,
      kAddComments
    ];

    return uiControls;
  }

  static Map<String, dynamic> getMappingValues(String subDisposition) {
    final Map<String, dynamic> uiControls = Map<String, dynamic>();

    uiControls[kCustomerNonContactble + kVisitText] = [
      kChooseAddress,
      kAddComments,
      kRequestSuperVisorVisit,
    ];

    if (subDisposition == kCustomerOutOFStation ||
        subDisposition == kCustomerNotAvailableAddress ||
        subDisposition == kCustomerNotTrackableAndVehicleTraceable) {
      uiControls[kCustomerNonContactble + kVisitText] = [
        kChooseAddress,
        kAddComments,
        kRequestSuperVisorVisit,
        kHaveYouSeenVehicle,
        kVehicleWith,
        kVehicleImage
      ];
    }

    if (subDisposition == kDoorLocked) {
      uiControls[kCustomerNonContactble + kVisitText] = [
        kChooseAddress,
        kAddComments,
        kRequestSuperVisorVisit,
        kProofOfVisitType,
        kPleaseMention,
        kImageProof,
        kHaveYouSeenVehicle,
        kVehicleWith,
        kVehicleImage
      ];
    }
    return uiControls;
  }

  static List<String> getControlsList(String key) {
    Map<String, dynamic> uiControls = recordPTPUIControlsList();
    return uiControls[key]?.cast<String>() ?? [];
  }

  static List<String> getControllerListWithSubDisposition(
      String key, String subDisposition) {
    Map<String, dynamic> uiControls = getMappingValues(subDisposition);
    return uiControls[key]?.cast<String>() ?? [];
  }
}
