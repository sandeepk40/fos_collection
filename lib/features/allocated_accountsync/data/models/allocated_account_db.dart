import "package:realm/realm.dart";

part "allocated_account_db.g.dart";

@RealmModel()
class _AllocatedAccountDB {
  @PrimaryKey()
  late String hpaNumber;

  late String firstName;
  late String? middleName;
  late String lastName;
  late double amount;
  late double? currentDemand;
  late String riskRating;
  late DateTime? dDate;
  late int? openingDpd;
  late int? currentDpd;
  late bool? ccReferred;
  late DateTime? lastEmiDate;
  late String accountStatus;
  late String? frequency;
  late int? ageing;
  late int? dDay;
  late bool? openPTP;
  late bool? brokenPTP;
  late bool? newAllocation;
  late bool? followUp;
  late bool? nbd;
  late bool? fullyPaid;
  late bool? partiallyPaid;
  late bool? unpaidThisMonth;
  late bool? lastTwoMonthNoMovement;
  late bool? lastThreeMonthNoMovement;
  late bool? supervisorVisitNeeded;
  late bool? preApprovedSettlementOffer;
  late bool? approvedSettlement;
  late bool? legalInitiated;
  late bool? nachActive;
  late bool? nonStarter;
  late bool? monthOnBook36;
  late double? aic;
  late bool? forwardFlow;
  late bool? rollBack;
  late bool? normalised;
  late bool? stabilised;
  late DateTime syncDate;
  late String? vehicleRegNumber;
}