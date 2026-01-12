import "package:equatable/equatable.dart";
import "package:flutter/material.dart";
import "../../../../accounts/account_details/domain/entities/account_details_alert_entity.dart";
import "../../../../accounts/account_details/domain/entities/collateral_details_entity.dart";
import "../../../../accounts/account_details/domain/entities/loan_details_entity.dart";
import "contact_address_entity.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/entity/contact_number_entity.dart";

class AllocatedAccountDataEntity {
  final List<AllocatedAccountEntity> allocatedAccounts;
  final int? totalCount;
  final List<String>? focusCustomerFilterList;

  AllocatedAccountDataEntity(
      {required this.allocatedAccounts,
      this.totalCount,
      this.focusCustomerFilterList});
}

class AllocatedAccountEntity with EquatableMixin {
  AllocatedAccountEntity({
    this.accountName = "",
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
    this.isAllocatedToMyReportee,
    this.vehicleRegNumber,
    this.legalInitiated,
    this.lineOfBusiness,
    this.contractStatus,
    this.clusterId,
    this.customerEmail,
    this.customerName,
    this.repoStatus,
    this.totalOverdue,
    this.aic,
    this.legalCharges,
    this.cashHandlingCharges,
    this.vehicleReleaseCharges,
    this.chequeReturnCharges,
    this.thirtyPlusSixtyOnBooks,
    this.totalOutstanding,
    this.accountType,
    this.isIndividual,
    this.isFollowup,
    this.isPTP,
    this.isCycleDue,
    this.ptpDate,
    this.followupDate,
    this.entityName,
    this.assetClassificationNPA,
    this.superVisorVisitStatus,
    this.loanAccountBranchCode,
    this.contactNumberList = const [],
    this.addressEntity = const [],
    this.loanDetailsEntity,
    this.vehicleDetailsEntity,
    this.is3BrokenPTP,
    this.approvedSettlement,
    this.preApprovedSettlementOffer,
    this.srVisitReqStat,
    this.srVisitStatusDspDate,
    this.srVisitStatusExpDate,
    this.nachOfflineStatus,
    this.hasLinkedLoan,
    this.isRepaymentAboveTwoLakh,
    this.aum,
    this.currentAgeing,
    this.openingAgeing,
    this.focusCustomerTag,
    this.penalCharges,
    this.nachStatus,
  });

  final String accountName;
  final String? focusCustomerTag;
  final String loanAccountNumber;
  final String amount;
  final double? currentDemand;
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
  final bool? isAllocatedToMyReportee;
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
  final List<AddressEntity>? addressEntity;
  final double? aic;
  final double? chequeReturnCharges;
  final double? legalCharges;
  final double? vehicleReleaseCharges;
  final double? cashHandlingCharges;
  final double? totalOutstanding;
  final bool? assetClassificationNPA;
  final bool? thirtyPlusSixtyOnBooks;
  final String? accountType;
  final bool? isIndividual;
  final bool? isFollowup;
  final bool? isPTP;
  final bool? isCycleDue;
  final DateTime? ptpDate;
  final DateTime? followupDate;
  final String? entityName;
  final String? superVisorVisitStatus;
  final String? loanAccountBranchCode;
  final LoanDetailsEntity? loanDetailsEntity;
  final CollateralDetailsEntity? vehicleDetailsEntity;
  final bool? is3BrokenPTP;
  final bool? preApprovedSettlementOffer;
  final bool? approvedSettlement;
  final String? srVisitReqStat;
  final DateTime? srVisitStatusDspDate;
  final DateTime? srVisitStatusExpDate;
  final String? nachOfflineStatus;
  final bool? isRepaymentAboveTwoLakh;
  final bool? hasLinkedLoan;
  final double? aum;
  final String? openingAgeing;
  final String? currentAgeing;
  final String? penalCharges;
  final AccountDetailsAlertEntity? nachStatus;

  AllocatedAccountEntity copyWith({
    String? accountName,
    String? loanAccountNumber,
    String? focusCustomerTag,
    String? amount,
    double? currentDemand,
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
    bool? isAllocatedToMyReportee,
    String? vehicleRegNumber,
    bool? legalInitiated,
    String? lineOfBusiness,
    String? contractStatus,
    String? clusterId,
    String? customerEmail,
    String? customerName,
    String? repoStatus,
    double? totalOverdue,
    double? aic,
    double? chequeReturnCharges,
    double? legalCharges,
    double? vehicleReleaseCharges,
    double? cashHandlingCharges,
    double? totalOutstanding,
    bool? assetClassificationNPA,
    bool? thirtyPlusSixtyOnBooks,
    String? accountType,
    bool? isIndividual,
    bool? isFollowup,
    bool? isPTP,
    bool? isCycleDue,
    String? entityName,
    DateTime? ptpDate,
    DateTime? followupDate,
    String? superVisorVisitStatus,
    bool? isCustomerVehicleTracebleStatus,
    String? loanAccountBranchCode,
    List<ContactNumberEntity>? contactNumberList,
    List<AddressEntity>? addressEntity,
    LoanDetailsEntity? loanDetailsEntity,
    CollateralDetailsEntity? vehicleDetailsEntity,
    bool? is3BrokenPTP,
    bool? preApprovedSettlementOffer,
    bool? approvedSettlement,
    String? srVisitReqStat,
    DateTime? srVisitStatusDspDate,
    DateTime? srVisitStatusExpDate,
    String? nachOfflineStatus,
    bool? isRepaymentAboveTwoLakh,
    bool? hasLinkedLoan,
    double? aum,
    String? openingAgeing,
    String? currentAgeing,
    String? penalCharges,
    AccountDetailsAlertEntity? nachStatus,
  }) {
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
        isAllocatedToMyReportee:
            isAllocatedToMyReportee ?? this.isAllocatedToMyReportee,
        vehicleRegNumber: vehicleRegNumber ?? this.vehicleRegNumber,
        legalInitiated: legalInitiated ?? this.legalInitiated,
        lineOfBusiness: lineOfBusiness ?? this.lineOfBusiness,
        contractStatus: contractStatus ?? this.contractStatus,
        clusterId: clusterId ?? this.clusterId,
        customerEmail: customerEmail ?? this.customerEmail,
        customerName: customerName ?? this.customerName,
        repoStatus: repoStatus ?? this.repoStatus,
        totalOverdue: totalOverdue ?? this.totalOverdue,
        aic: aic ?? this.aic,
        legalCharges: legalCharges ?? this.legalCharges,
        cashHandlingCharges: cashHandlingCharges ?? this.cashHandlingCharges,
        vehicleReleaseCharges:
            vehicleReleaseCharges ?? this.vehicleReleaseCharges,
        chequeReturnCharges: chequeReturnCharges ?? this.chequeReturnCharges,
        totalOutstanding: totalOutstanding ?? this.totalOutstanding,
        assetClassificationNPA:
            assetClassificationNPA ?? this.assetClassificationNPA,
        accountType: accountType ?? this.accountType,
        entityName: entityName ?? this.entityName,
        isIndividual: isIndividual ?? this.isIndividual,
        isFollowup: isFollowup ?? this.isFollowup,
        isPTP: isPTP ?? this.isPTP,
        isCycleDue: isCycleDue ?? this.isCycleDue,
        followupDate: followupDate ?? this.followupDate,
        ptpDate: ptpDate ?? this.ptpDate,
        superVisorVisitStatus:
            superVisorVisitStatus ?? this.superVisorVisitStatus,
        thirtyPlusSixtyOnBooks:
            thirtyPlusSixtyOnBooks ?? this.thirtyPlusSixtyOnBooks,
        loanAccountBranchCode:
            loanAccountBranchCode ?? this.loanAccountBranchCode,
        contactNumberList: contactNumberList ?? this.contactNumberList,
        addressEntity: addressEntity ?? this.addressEntity,
        loanDetailsEntity: loanDetailsEntity ?? this.loanDetailsEntity,
        vehicleDetailsEntity: vehicleDetailsEntity ?? this.vehicleDetailsEntity,
        is3BrokenPTP: is3BrokenPTP ?? this.is3BrokenPTP,
        approvedSettlement: approvedSettlement ?? this.approvedSettlement,
        preApprovedSettlementOffer:
            preApprovedSettlementOffer ?? this.preApprovedSettlementOffer,
        srVisitReqStat: srVisitReqStat ?? this.srVisitReqStat,
        srVisitStatusDspDate: srVisitStatusDspDate ?? this.srVisitStatusDspDate,
        srVisitStatusExpDate: srVisitStatusExpDate ?? this.srVisitStatusExpDate,
        nachOfflineStatus: nachOfflineStatus ?? this.nachOfflineStatus,
        hasLinkedLoan: hasLinkedLoan ?? this.hasLinkedLoan,
        isRepaymentAboveTwoLakh:
            isRepaymentAboveTwoLakh ?? this.isRepaymentAboveTwoLakh,
        aum: aum ?? this.aum,
        currentAgeing: currentAgeing ?? this.currentAgeing,
        openingAgeing: openingAgeing ?? this.openingAgeing,
        focusCustomerTag: focusCustomerTag ?? this.focusCustomerTag,
        penalCharges: penalCharges ?? this.penalCharges,
        nachStatus: nachStatus ?? this.nachStatus);
  }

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
        hasLinkedLoan,
        riskRatingText,
        riskRatingColor,
        allocatedUser,
        isAllocatedToMyReportee,
        contactNumberList,
        loanAccountBranchCode,
        vehicleRegNumber,
        legalInitiated,
        lineOfBusiness,
        contractStatus,
        clusterId,
        customerEmail,
        customerName,
        repoStatus,
        superVisorVisitStatus,
        totalOverdue,
        addressEntity,
        isFollowup,
        isPTP,
        isCycleDue,
        ptpDate,
        followupDate,
        loanDetailsEntity,
        vehicleDetailsEntity,
        is3BrokenPTP,
        preApprovedSettlementOffer,
        approvedSettlement,
        srVisitReqStat,
        srVisitStatusDspDate,
        srVisitStatusExpDate,
        nachOfflineStatus,
        isRepaymentAboveTwoLakh,
        aum,
        currentAgeing,
        openingAgeing,
        focusCustomerTag,
        penalCharges,
        nachStatus
      ];
}
