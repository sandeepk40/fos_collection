import "package:realm/realm.dart";

part "record_payment_receipt_no_db.g.dart";

@RealmModel()
class _RecordPaymentReceiptNoDB {
  @PrimaryKey()
  late String receiptNo;

  late String status;
}