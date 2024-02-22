import "../../../../core/collection_enums.dart";
import "../../../accounts/allocated_accounts/allocated_accounts_constants.dart";

class AllocatedAccountsUtils {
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
}
