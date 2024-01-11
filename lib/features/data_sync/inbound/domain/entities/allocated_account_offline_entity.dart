import "package:equatable/equatable.dart";

import "../../../../../core/collection_enums.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../accounts/account_details/domain/entities/payment_history_entity.dart";

class AllocatedAccountOfflineDataEntity with EquatableMixin {
  final List<AllocatedAccountOfflineEntity?>? allocatedAccounts;
  final int? totalCount;
  AllocatedAccountOfflineDataEntity(this.allocatedAccounts, this.totalCount);

  @override
  List<Object?> get props => [allocatedAccounts, totalCount];
}

class AllocatedAccountOfflineEntity with EquatableMixin {
  final String? firstName;
  final String? middleName;
  final String? lastName;
  final String? loanAccountNumber;
  final CaseType? accountStatus; // Possible values

  final double? amount;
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
  final double? aic;
  final double? chequeReturnCharges;
  final double? legalCharges;
  final double? vehicleReleaseCharges;
  final double? cashHandlingCharges;
  final double? totalOutstanding;
  final String? accountType;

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
  final String? vehicleRegNumber;
  final String? lineOfBusiness;
  final String? contractStatus;
  final String? clusterId;
  final String? customerEmail;
  final String? customerName;
  final String? repoStatus;
  final double? totalOverdue;
  final bool? isIndividual;
  final String? entityName;
  final List<ContactNumberEntity>? contactNumberEntityList;
  final List<ContactAddressEntity>? contactAddressEntityList;
  final List<PaymentHistoryItemEntity>? paymentHistoryItemEntityList;

  AllocatedAccountOfflineEntity(
      {this.firstName,
      this.middleName,
      this.lastName,
      this.loanAccountNumber,
      this.amount,
      this.currentDemand,
      this.riskRating,
      this.dDate,
      this.ccReferred,
      this.openingDpd,
      this.currentDpd,
      this.lastEmiDate,
      this.accountStatus,
      this.newAllocation,
      this.openPTP,
      this.brokenPTP,
      this.assetClassificationNPA,
      this.fullyPaid,
      this.partiallyPaid,
      this.unpaidForThisMonth,
      this.nextDueDay,
      this.ageing,
      this.paymentFrequency,
      this.nachStatus,
      this.nonStarter,
      this.supervisorVisitNeeded,
      this.isPresettlementApproved,
      this.isSettlementApproved,
      this.legalInitiated,
      this.thirtyPlusSixMonthOnBook,
      this.aic,
      this.legalCharges,
      this.cashHandlingCharges,
      this.chequeReturnCharges,
      this.vehicleReleaseCharges,
      this.totalOutstanding,
      this.accountType,
      this.isFollowup,
      this.forwardFlow,
      this.rollBack,
      this.normalised,
      this.stabilised,
      this.lastTwoMonthNoMovement,
      this.lastThreeMonthNoMovement,
      // required this.fatherName,
      // required this.allocationDate,
      // required this.lastRecieptDate,
      // required this.totalOutstanding,
      // required this.ccReferredDate,
      this.vehicleRegNumber,
      this.lineOfBusiness,
      this.contractStatus,
      this.clusterId,
      this.customerEmail,
      this.customerName,
      this.repoStatus,
      this.totalOverdue,
      this.entityName,
      this.isIndividual,
      this.contactNumberEntityList,
      this.contactAddressEntityList,
      this.paymentHistoryItemEntityList});

  @override
  List<Object?> get props => [loanAccountNumber];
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

enum PaymentFrequencyEnum { monthly, quarterly, halfYearly }
