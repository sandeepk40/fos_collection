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
  late double? chequeReturnCharges;
  late double? legalCharges;
  late double? vehicleReleaseCharges;
  late double? cashHandlingCharges;
  late double? totalOutstanding;
  late bool? forwardFlow;
  late bool? rollBack;
  late bool? normalised;
  late bool? stabilised;
  late bool? assetClassificationNPA;
  late bool? thirtyPlusSixtyOnBooks;
  late DateTime syncDate;
  late String? vehicleRegNumber;
  late String? lineOfBusiness;
  late String? contractStatus;
  late String? clusterId;
  late String? customerEmail;
  late String? customerName;
  late String? repoStatus;
  late String? accountType;
  late double? totalOverdue;
  late bool? isIndividual;
  late String? entityName;
  late List<_ContactNumberListDB> contactNumberDBList;
  late List<_ContactAddressListDB> contactAddressDBList;
  late List<_PaymentHistoryListDB> paymentHistoryDBList;
}

@RealmModel()
class _ContactNumberListDB {
  @PrimaryKey()
  late int? primaryBorrowerContactNumberId;

  late String? primaryBorrowerContactNumberType;
  late String? contactNumber;
  late bool? invalidContactNumber;
}

@RealmModel()
class _ContactAddressListDB {
  @PrimaryKey()
  late int? primaryBorrowerAddressId;

  late String? primaryBorrowerAddressType;
  late String? addressLine1;
  late String? addressLine2;
  late String? addressLine3;
  late String? city;
  late String? state;
}

@RealmModel()
class _PaymentHistoryListDB {
  @PrimaryKey()
  late int? paymentId;
  late String? receiptNo;
  late String? paymentDate;
  late double? amount;
  late String? paymentMode;
  late String? mobileNo;
}
