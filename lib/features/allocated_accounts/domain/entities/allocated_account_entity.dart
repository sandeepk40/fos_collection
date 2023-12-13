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
      this.vehicleRegNumber,
      this.legalInitiated,
      this.lineOfBusiness,
      this.contractStatus,
      this.clusterId,
      this.customerEmail,
      this.customerName,
      this.repoStatus,
      this.totalOverdue,
      this.contactNumberList,
      this.contactAddressList});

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
  final String? vehicleRegNumber;
  final bool? legalInitiated;
  final String? lineOfBusiness;
  final String? contractStatus;
  final String? clusterId;
  final String? customerEmail;
  final String? customerName;
  final String? repoStatus;
  final double? totalOverdue;
  final List<ContactNumberEntity>? contactNumberList;
  final List<ContactAddressEntity>? contactAddressList;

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
        vehicleRegNumber,
        legalInitiated,
        lineOfBusiness,
        contractStatus,
        clusterId,
        customerEmail,
        customerName,
        repoStatus,
        totalOverdue,
        contactAddressList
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

class ContactAddressEntity with EquatableMixin {
  final int? primaryBorrowerAddressId;
  final String? primaryBorrowerAddressType;
  final String? addressLine1;
  final String? addressLine2;
  final String? addressLine3;
  final String? city;
  final String? state;

  ContactAddressEntity(
      {this.primaryBorrowerAddressId,
      this.primaryBorrowerAddressType,
      this.addressLine1,
      this.addressLine2,
      this.addressLine3,
      this.city,
      this.state});

  @override
  List<Object?> get props => [
        primaryBorrowerAddressId,
        primaryBorrowerAddressType,
        addressLine1,
        addressLine2,
        addressLine3,
        city,
        state
      ];
}
