import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "../../../../core/collection_enums.dart";

class AllocatedAccountDataEntity {
  final List<AllocatedAccountEntity> allocatedAccounts;
  final int? totalCount;

  AllocatedAccountDataEntity(this.allocatedAccounts, this.totalCount);
}

class AllocatedAccountEntity with EquatableMixin {
  AllocatedAccountEntity(
      {required this.accountName,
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
      this.allocatedUser,
      this.contactNumberList});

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
  final bool? allocatedUser;
  final List<ContactNumberEntity>? contactNumberList;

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
        riskRatingColor,
        allocatedUser,
        contactNumberList,
      ];
}

class ContactNumberEntity with EquatableMixin {
  final int? primaryBorrowerContactNumberId;
  final String? primaryBorrowerContactNumberType;
  final String? contactNumber;
  final bool? invalidContactNumber;

  ContactNumberEntity(
      {this.primaryBorrowerContactNumberId,
      this.primaryBorrowerContactNumberType,
      this.contactNumber,
      this.invalidContactNumber});

  @override
  List<Object?> get props => [
        primaryBorrowerContactNumberId,
        primaryBorrowerContactNumberType,
        contactNumber,
        invalidContactNumber
      ];
}
