import 'package:flutter/material.dart';
import 'package:fos_collection/core/constants/app_colors.dart';
import 'package:fos_collection/features/accounts/domain/entities/account_listing_entity.dart';

extension RiskTypeExtension on RiskTypeEnum {
  String get riskTypeText {
    switch (this) {
      case RiskTypeEnum.veryLowRisk:
        return 'Very Low Risk';
      case RiskTypeEnum.lowRisk:
        return 'Low Risk';
      case RiskTypeEnum.mediumRisk:
        return 'Medium Risk';
      case RiskTypeEnum.highRisk:
        return 'High Risk';
      case RiskTypeEnum.veryHighRisk:
        return 'Very High Risk';
      default:
        return '';
    }
  }

  Color get riskTypeColor {
    switch (this) {
      case RiskTypeEnum.veryLowRisk:
        return const Color(veryLowRiskColor);
      case RiskTypeEnum.lowRisk:
        return const Color(lowRiskColor);
      case RiskTypeEnum.mediumRisk:
        return const Color(mediumRiskColor);
      case RiskTypeEnum.highRisk:
        return const Color(highRiskColor);
      case RiskTypeEnum.veryHighRisk:
        return const Color(veryHighRiskColor);
      default:
        return Colors.red;
    }
  }
}
