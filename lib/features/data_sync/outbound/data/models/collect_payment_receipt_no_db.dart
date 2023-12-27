import "package:realm/realm.dart";

part "collect_payment_receipt_no_db.g.dart";

@RealmModel()
class _CollectPaymentReceiptNoDB {
  @PrimaryKey()
  late String receiptNo;

  late String accountType;
  late String status;
}