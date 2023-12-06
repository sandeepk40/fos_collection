import "package:realm/realm.dart";
import "record_payment_db.dart";
import "record_ptp_db.dart";

part "outbound_sync_event_db.g.dart";

@RealmModel()
class _OutboundSyncEventDB {
  @PrimaryKey()
  late ObjectId id;

  late String hpaNo;
  late List<$RecordPtpDB> ptpRecords;
  late List<$RecordPaymentDB> paymentRecords;
}