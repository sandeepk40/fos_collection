import "package:realm/realm.dart";

import "record_ptp_db.dart";

part "collect_payment_db.g.dart";

@RealmModel()
class _CollectPaymentDB {
  @PrimaryKey()
  late String id;

  //-- Ptp
  late $RecordPtpDB? recordPtpDB;

  //-- Collection Payment
  late double? totalOverdueAmount;
  late String? mobileNumber; //TODO: need to check to remove

  late List<_CollectPaymentTransactionDB> transactions;
  late List<_CollectPaymentDenominationDB> denominations;

  late int? totalNoOfCoinsAndNotes;
  late double? totalReceivedAmount;
  late double? amountToBeReturned;

  late String? accountHolderName;
  late String? accountNumber;
  late String? chequeNumber;
  late String? chequeDate;
  late String? ifscCode;
  late String? bankName;
  late String? branchName;
  late String? ddNumber;
  late String? ddDate;
  late double? totalTransactionAmount;
  late String? loanAccountType;
}

@RealmModel()
class _CollectPaymentTransactionDB {
  @PrimaryKey()
  late ObjectId id;

  late String transactionType;
  late double transactionAmount;
  late String? insuranceType;
}

@RealmModel()
class _CollectPaymentDenominationDB {
  @PrimaryKey()
  late ObjectId id;

  late double denominationValue;
  late int quantity;
  late double amount;
}
