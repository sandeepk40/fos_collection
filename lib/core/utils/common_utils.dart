import 'dart:ffi';

import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart';
import 'package:intl/intl.dart';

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
    return (NumberFormat.currency(locale: 'en_IN', symbol: '₹').format(amount))
        .replaceAll('.00', '');
  }
}
