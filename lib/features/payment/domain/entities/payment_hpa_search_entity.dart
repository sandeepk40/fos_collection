import "package:equatable/equatable.dart";
import "package:flutter/material.dart";

import "../../../../core/collection_enums.dart";

class PaymentHpaSearchEntity with EquatableMixin {

  final String accountName;
  final String loanAccountNumber;
  final String amount;
  final String? currentDemand;
  final String? lastEmiDate;
  final String dDate;
  final String? openingDPD;
  final String? currentDPD;
  final RiskType? riskType;
  final CaseType caseType;
  final bool ccReferred;
  final String riskRatingText;
  final Color riskRatingColor;

  PaymentHpaSearchEntity({
    required this.accountName,
    required this.loanAccountNumber,
    required this.amount,
    this.currentDemand,
    this.riskType,
    required this.dDate,
    required this.ccReferred,
    this.openingDPD,
    this.currentDPD,
    this.lastEmiDate,
    required this.caseType,
    required this.riskRatingText,
    required this.riskRatingColor,
  });

  @override
  List<Object?> get props => [
        accountName,
        loanAccountNumber,
        amount,
        currentDemand,
        lastEmiDate,
        dDate,
        openingDPD,
        currentDPD,
        riskType,
        caseType,
        ccReferred,
        riskRatingText,
        riskRatingColor
      ];
}
