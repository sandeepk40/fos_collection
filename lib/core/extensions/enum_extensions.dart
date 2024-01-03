import "package:dls/colors/app_colors.dart";
import "package:flutter/material.dart";
import "../../features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "../../features/common/user/domain/entities/user_info_entity.dart";
import "../collection_enums.dart";
import "../constants/app_colors.dart";
import "../constants/app_strings.dart";

extension RiskTypeExtension on RiskType {
  String get riskTypeText {
    switch (this) {
      case RiskType.veryLowRisk:
        return AllocatedAccountsConstants.kRiskRatingVeryLow;
      case RiskType.lowRisk:
        return AllocatedAccountsConstants.kRiskRatingLow;
      case RiskType.mediumRisk:
        return AllocatedAccountsConstants.kRiskRatingMedium;
      case RiskType.highRisk:
        return AllocatedAccountsConstants.kRiskRatingHigh;
      case RiskType.veryHighRisk:
        return AllocatedAccountsConstants.kRiskRatingVeryHigh;
      default:
        return "";
    }
  }

  Color get riskTypeColor {
    switch (this) {
      case RiskType.veryLowRisk:
        return kVeryLowRiskColor;
      case RiskType.lowRisk:
        return kLowRiskColor;
      case RiskType.mediumRisk:
        return kMediumRiskColor;
      case RiskType.highRisk:
        return kHighRiskColor;
      case RiskType.veryHighRisk:
        return kVeryHighRiskColor;
      default:
        return Colors.transparent;
    }
  }
}

extension UserTypeExtension on UserType {
  String get userStatus {
    switch (this) {
      case UserType.bau:
        return kBusinessCollection;
      case UserType.bcv:
        return kBusinessCollection;
      case UserType.bfe:
        return kBusinessCollection;
      case UserType.blm:
        return kBusinessCollection;
      case UserType.bre:
        return kBusinessCollection;
      case UserType.bso:
        return kBusinessCollection;
      case UserType.csb:
        return kCollectionOnly;
      case UserType.chb:
        return kCollectionOnly;
      case UserType.cnp:
        return kCollectionOnly;
      case UserType.cbd:
        return kCollectionOnly;
      case UserType.bdm:
        return kBusinessCollection;
      case UserType.bpl:
        return kNoAccess;
      case UserType.b2w:
        return kNoAccess;
      default:
        return kBusinessCollection;
    }
  }
}

extension ViewPayInSlipTypeExtension on ViewPayInSlipType {
  String get text {
    switch (this) {
      case ViewPayInSlipType.all:
        return kAll;
      case ViewPayInSlipType.created:
        return kCreated;
      case ViewPayInSlipType.pending:
        return kPending;
      case ViewPayInSlipType.rejected:
        return kRejected;
      case ViewPayInSlipType.completed:
        return kCompleted;
    }
  }

  Color get color {
    switch (this) {
      case ViewPayInSlipType.all:
        return AppColors.primaryBlack;
      case ViewPayInSlipType.created:
        return AppColors.primaryBlack;
      case ViewPayInSlipType.rejected:
        return AppColors.primaryRed;
      case ViewPayInSlipType.pending:
        return AppColors.secondaryOrange;
      case ViewPayInSlipType.completed:
        return AppColors.secondaryDarkGreen;
    }
  }
}

extension StringExtension on String {
  String capitalize() {
    //TODO: please handle error
    return "${this[0].toUpperCase()}${this.substring(1)}";
  }

  String capitalizeWithLowercase() {
    //TODO: please handle error
    return "${this[0].toUpperCase()}${this.substring(1).toLowerCase()}";
  }
}
