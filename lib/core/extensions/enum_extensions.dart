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
        return kVeryLowRiskColor;
      case RiskTypeEnum.lowRisk:
        return kLowRiskColor;
      case RiskTypeEnum.mediumRisk:
        return kMediumRiskColor;
      case RiskTypeEnum.highRisk:
        return kHighRiskColor;
      case RiskTypeEnum.veryHighRisk:
        return kVeryHighRiskColor;
      default:
        return kTransparentColor;
    }
  }
}
