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
      case "Amount":
        return PTPMoMFields.amount;
      case "Person Contacted":
        return PTPMoMFields.personContacted;
      case "PTP Date":
        return PTPMoMFields.ptpDate;
      case "Time":
        return PTPMoMFields.time;
      case "Choose address":
        return PTPMoMFields.chooseAddress;
      case "Add comments":
        return PTPMoMFields.addComment;
      case "Have you Seen Vehicle":
        return PTPMoMFields.haveYouSeenVehicle;
      case "Vehicle With":
        return PTPMoMFields.vehicleWith;
      case "Vehicle Image":
        return PTPMoMFields.vehicleImage;
      case "Contact Number":
        return PTPMoMFields.contactNumber;
      default:
        return PTPMoMFields.none;
    }
  }
}
