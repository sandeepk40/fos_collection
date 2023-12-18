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
      {this.accountName = "",
      this.loanAccountNumber = "",
      this.amount = "",
      this.currentDemand,
      this.riskType,
      this.dDate = "",
      this.ccReferred = false,
      this.openingDPD,
      this.currentDPD,
      this.lastEmiDate,
      this.caseType,
      this.riskRatingText = "",
      this.riskRatingColor,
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
      this.contactNumberList = const [],
      this.contactAddressList = const []});

  final String accountName;
  final String loanAccountNumber;
  final String amount;
  final String? currentDemand;
  final String? lastEmiDate;
  final String dDate;
  final String? openingDPD;
  final String? currentDPD;
  final RiskType? riskType;
  final CaseType? caseType;
  final bool ccReferred;
  final String riskRatingText;
  final Color? riskRatingColor;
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

  AllocatedAccountEntity copyWith(
      {String? accountName,
      String? loanAccountNumber,
      String? amount,
      String? currentDemand,
      String? lastEmiDate,
      String? dDate,
      String? openingDPD,
      String? currentDPD,
      RiskType? riskType,
      CaseType? caseType,
      bool? ccReferred,
      String? riskRatingText,
      Color? riskRatingColor,
      bool? allocatedUser,
      String? vehicleRegNumber,
      bool? legalInitiated,
      String? lineOfBusiness,
      String? contractStatus,
      String? clusterId,
      String? customerEmail,
      String? customerName,
      String? repoStatus,
      double? totalOverdue,
      List<ContactNumberEntity>? contactNumberList,
      List<ContactAddressEntity>? contactAddressList}) {
    return AllocatedAccountEntity(
        accountName: accountName ?? this.accountName,
        loanAccountNumber: loanAccountNumber ?? this.loanAccountNumber,
        amount: amount ?? this.amount,
        currentDemand: currentDemand ?? this.currentDemand,
        lastEmiDate: lastEmiDate ?? this.lastEmiDate,
        dDate: dDate ?? this.dDate,
        openingDPD: openingDPD ?? this.openingDPD,
        currentDPD: currentDPD ?? this.currentDPD,
        riskType: riskType ?? this.riskType,
        caseType: caseType ?? this.caseType,
        ccReferred: ccReferred ?? this.ccReferred,
        riskRatingText: riskRatingText ?? this.riskRatingText,
        riskRatingColor: riskRatingColor ?? this.riskRatingColor,
        allocatedUser: allocatedUser ?? this.allocatedUser,
        vehicleRegNumber: vehicleRegNumber ?? this.vehicleRegNumber,
        legalInitiated: legalInitiated ?? this.legalInitiated,
        lineOfBusiness: lineOfBusiness ?? this.lineOfBusiness,
        contractStatus: contractStatus ?? this.contractStatus,
        clusterId: clusterId ?? this.clusterId,
        customerEmail: customerEmail ?? this.customerEmail,
        customerName: customerName ?? this.customerName,
        repoStatus: repoStatus ?? this.repoStatus,
        totalOverdue: totalOverdue ?? this.totalOverdue,
        contactNumberList: contactNumberList ?? this.contactNumberList,
        contactAddressList: contactAddressList ?? this.contactAddressList);
  }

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
