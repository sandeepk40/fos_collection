import "package:fos_collection/core/constants/app_strings.dart";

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

    return uiControls;
  }

  static List<String> getControlsList(String key) {
    Map<String, dynamic> uiControls = recordPTPUIControlsList();
    return uiControls[key]?.cast<String>() ?? [];
  }
}
