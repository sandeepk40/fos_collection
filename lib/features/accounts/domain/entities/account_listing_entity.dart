import 'dart:ffi';
import 'package:flutter/material.dart';

class AccountListingEntity {
  AccountListingEntity({
    required this.accountName,
    required this.loanAccountNumber,
    required this.amount,
    this.currentDemand,
    this.riskType = RiskTypeEnum.none,
    required this.dDate,
    this.ccReffered,
    this.openingDPD,
    this.currentDPD,
    this.lastEmiDate,
    required this.caseType,
    this.riskRatingText,
    this.riskRatingColor,
  });

  final String accountName;
  final String loanAccountNumber;
  final double amount;
  final double? currentDemand;
  final String? lastEmiDate;
  final String dDate;
  final int? openingDPD;
  final int? currentDPD;
  final RiskTypeEnum riskType;
  final CaseType caseType;
  final bool? ccReffered;
  final String? riskRatingText;
  final Color? riskRatingColor;
}

enum CaseType { pd, sbc, hbc, npc, bd, dl }

enum RiskTypeEnum {
  veryLowRisk,
  lowRisk,
  mediumRisk,
  highRisk,
  veryHighRisk,
  none
}
