import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart';

class CommonUtils {
  static RiskType getRiskType(String riskRating) {
    switch (riskRating) {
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
