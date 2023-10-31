import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart';

class CommonUtils {
  static RiskType getRiskType(String riskRating) {
    switch (riskRating) {
      case AllocatedAccountsConstants.veryLowRisk:
        return RiskType.veryLowRisk;
      case AllocatedAccountsConstants.lowRisk:
        return RiskType.lowRisk;
      case AllocatedAccountsConstants.mediumRisk:
        return RiskType.mediumRisk;
      case AllocatedAccountsConstants.highRisk:
        return RiskType.highRisk;
      case AllocatedAccountsConstants.veryHighRisk:
        return RiskType.veryHighRisk;
      default:
        return RiskType.none;
    }
  }
}
