import "package:realm/realm.dart";

part "record_payment_db.g.dart";

@RealmModel()
class $RecordPaymentDB {
  @PrimaryKey()
  late ObjectId id;

  late String hpaNo;
  late String paymentMode;
  late String mobileNo;
  late String? userId;
  late String? clusterId;
  late String? customerName;

  late int? chequeNo;
  late String? chequeDate;
  late String? ifscCode;
  late String? ddNumber;
  late String? ddDate;
  late String? receiptNo;
  late String? receiptDate;
  late int? totalAmount;
  late String? batchStatus;
  late String? createdDt;
  late List<$RecordPaymentDenominationDB> denominations;
  late List<$RecordPaymentTransactionDB> transactions;
}

@RealmModel()
class $RecordPaymentDenominationDB {
  @PrimaryKey()
  late ObjectId id;

  late int denominationValue;
  late int quantity;
}

@RealmModel()
class $RecordPaymentTransactionDB {
  @PrimaryKey()
  late ObjectId id;

  late String transactionType;
  late double transactionAmount;
}