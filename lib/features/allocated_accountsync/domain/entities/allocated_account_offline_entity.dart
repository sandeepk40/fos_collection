import 'package:equatable/equatable.dart';

import 'package:fos_collection/core/collection_enums.dart';

class AllocatedAccountOfflineDataEntity {
   final List<AllocatedAccountOfflineEntity> allocatedAccounts;
   final int? totalCount;
   AllocatedAccountOfflineDataEntity(this.allocatedAccounts, this.totalCount);
}

class AllocatedAccountOfflineEntity with EquatableMixin {
  final String firstName;
  final String? middleName;
  final String lastName;
  final String loanAccountNumber;
  final CaseType? accountStatus; // Possible values

  final double amount;
  // final double? overdueDemand;
  // final double? disposalLossAmount;

  final double? currentDemand;

  final DateTime? dDate;
  // final DateTime dueDate;
  // final DateTime badDebtDate;
  // late DateTime disposalLossDate;

  final int? openingDpd;
  final int? currentDpd;
  final DateTime? lastEmiDate;
  final bool? ccReferred;

  /* Filter & Sort: 1. CollectionStatus */
  final bool? newAllocation;
  final bool? openPTP;
  final bool? brokenPTP;
  final bool? isFollowup;
  final bool? assetClassificationNPA; // Is It => NPA by Definition (NBD)
  final bool? fullyPaid;
  final bool? partiallyPaid;
  final bool? unpaidForThisMonth;
  final bool? lastTwoMonthNoMovement;
  final bool? lastThreeMonthNoMovement;
  final bool? supervisorVisitNeeded;

  /* Filter & Sort: 2. Ageing */
  final int? ageing;

  /* Filter & Sort: 3. Roll Rate */
  final bool? forwardFlow;
  final bool? rollBack;
  final bool? normalised;
  final bool? stabilised;

  /* Filter & Sort: 4. Risk Rating */
  final RiskType? riskRating; // 1 (Very Low), 2, 3, 4, 5 (Very High)

  /* Filter & Sort: 5. Actions */
  final bool? isPresettlementApproved;
  final bool? isSettlementApproved;
  final bool? legalInitiated;
  final bool? nachStatus;
  final bool? nonStarter;
  final bool? thirtyPlusSixMonthOnBook;
  final bool? afc;

  /* Filter & Sort: 7. Payment Frequency */
  final PaymentFrequencyEnum? paymentFrequency; // Possible values

  /* Filter & Sort: 8. Sort By (Function) */
  final int? nextDueDay; // If it dueDay

  // Additional Fields: Not needed as of now.
  // final String? fatherName;
  // final DateTime? allocationDate;
  // final DateTime? lastRecieptDate;
  // final double? totalOutstanding;
  // final DateTime? ccReferredDate;

  AllocatedAccountOfflineEntity({
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.loanAccountNumber,
    required this.amount,
    required this.currentDemand,
    required this.riskRating,
    required this.dDate,
    required this.ccReferred,
    required this.openingDpd,
    required this.currentDpd,
    required this.lastEmiDate,
    required this.accountStatus,
    required this.newAllocation,
    required this.openPTP,
    required this.brokenPTP,
    required this.assetClassificationNPA,
    required this.fullyPaid,
    required this.partiallyPaid,
    required this.unpaidForThisMonth,
    required this.nextDueDay,
    required this.ageing,
    required this.paymentFrequency,
    required this.nachStatus,
    required this.nonStarter,
    required this.supervisorVisitNeeded,
    required this.isPresettlementApproved,
    required this.isSettlementApproved,
    required this.legalInitiated,
    required this.thirtyPlusSixMonthOnBook,
    required this.afc,
    required this.isFollowup,
    required this.forwardFlow,
    required this.rollBack,
    required this.normalised,
    required this.stabilised,
    required this.lastTwoMonthNoMovement,
    required this.lastThreeMonthNoMovement,
    // required this.fatherName,
    // required this.allocationDate,
    // required this.lastRecieptDate,
    // required this.totalOutstanding,
    // required this.ccReferredDate,
  });

  @override
  List<Object?> get props => [loanAccountNumber];
}

enum PaymentFrequencyEnum {
  monthly, quarterly, halfYearly
}