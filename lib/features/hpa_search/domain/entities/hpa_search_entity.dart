import "dart:ui";

import "package:equatable/equatable.dart";

import "../../../../core/collection_enums.dart";

class HpaSearchEntity {
  final List<HpaSearchAccountEntity> allocatedAccounts;
  final int? totalCount;

  HpaSearchEntity(this.allocatedAccounts, this.totalCount);
}

class HpaSearchAccountEntity with EquatableMixin {
  HpaSearchAccountEntity({
    this.allocatedUser,
    required this.accountName,
    required this.accountType,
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

  final String accountName;
  final String loanAccountNumber;
  final  String accountType;
  final bool? allocatedUser;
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

  @override
  // TODO: implement props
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