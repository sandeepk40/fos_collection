import "package:realm/realm.dart";

part "record_payment_db.g.dart";

@RealmModel()
class $RecordPaymentDB {
  @PrimaryKey()
  late ObjectId id;

  //-- Ptp
  late String hpaNumber;
  late String contactMode;
  late String disposition;
  late String actionCode;
  late String customerEmail;
  late String clusterId;
  late String customerName;
  late String syncStatus;

  late String? personContacted;
  late String? subDisposition;
  late String? comments;
  late bool? isVehicleSeen;
  late String? vehicleIsWith;
  late List<String> vehicleImages;
  late String? syncError;

  //-- Collection Payment
  late double? totalOverdueAmount;
  late String? mobileNumber;

  late List<_RecordPaymentTransactionDB> transactions;
  late List<_RecordPaymentDenominationDB> denominations;

  late int? totalNoOfCoinsAndNotes;
  late double? totalReceivedAmount;
  late double? amountToBeReturned;

  late String? accountHolderName;
  late String? accountNumber;
  late int? chequeNumber;
  late String? chequeDate;
  late String? ifscCode;
  late String? bankName;
  late String? branchName;
  late String? ddNumber;
  late String? ddDate;
  late double? totalTransactionAmount;
}

@RealmModel()
class _RecordPaymentTransactionDB {
  @PrimaryKey()
  late ObjectId id;

  late String transactionType;
  late double transactionAmount;
  late String? insuranceType;
}

@RealmModel()
class _RecordPaymentDenominationDB {
  @PrimaryKey()
  late ObjectId id;

  late int denominationValue;
  late int quantity;
  late double amount;
}
