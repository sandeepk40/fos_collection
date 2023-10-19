import 'package:equatable/equatable.dart';

import '../../../accounts/domain/entities/account_listing_entity.dart';

class AccountOfflineEntity with EquatableMixin {
  final String firstName;
  final String? middleName;
  final String? fatherName;
  final String lastName;
  final String loanAccountNumber;

  final double amount;
  // final double? overdueDemand;
  // final double? disposalLossAmount;

  final double? currentDemand;
  final RiskTypeEnum riskRating;

  final DateTime? dDate;
  // final DateTime dueDate;
  // final DateTime badDebtDate;
  // late DateTime disposalLossDate;

  final int? openingDPD;
  final int? currentDPD;
  final DateTime? lastEMIDate;
  final bool isCCReferred;
  final CaseType accountStatus;

  final bool openPTP;
  final bool brokenPTP;
  final DateTime? allocationDate;
  final bool assetClassificationNPA;
  final bool fullPaid;
  final bool partiallyPaid;
  final bool unpaidForThisMonth;
  final DateTime? lastRecieptDate;
  final int? nextDueDay;
  final String ageing;
  final String paymentFrequency;
  final double? totalOutstanding;
  final bool nachStatus;
  final bool nonStarter;
  final bool supervisorVisit;
  final bool isPresettlementApproved;
  final bool isSettlementApproved;
  final bool ccReferred;
  final DateTime? ccReferredDate;
  final bool thirtyPlusSixOnBooks;
  final bool isFollowup;

  AccountOfflineEntity({
    required this.firstName,
    required this.middleName,
    required this.fatherName,
    required this.lastName,
    required this.loanAccountNumber,
    required this.amount,
    required this.currentDemand,
    required this.riskRating,
    required this.dDate,
    required this.openingDPD,
    required this.currentDPD,
    required this.lastEMIDate,
    required this.isCCReferred,
    required this.accountStatus,
    required this.openPTP,
    required this.brokenPTP,
    required this.allocationDate,
    required this.assetClassificationNPA,
    required this.fullPaid,
    required this.partiallyPaid,
    required this.unpaidForThisMonth,
    required this.lastRecieptDate,
    required this.nextDueDay,
    required this.ageing,
    required this.paymentFrequency,
    required this.totalOutstanding,
    required this.nachStatus,
    required this.nonStarter,
    required this.supervisorVisit,
    required this.isPresettlementApproved,
    required this.isSettlementApproved,
    required this.ccReferred,
    required this.ccReferredDate,
    required this.thirtyPlusSixOnBooks,
    required this.isFollowup,
  });

  @override
  List<Object?> get props => [loanAccountNumber];
}