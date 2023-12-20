import "package:realm/realm.dart";

part "outbound_sync_event_db.g.dart";

@RealmModel()
class _OutboundSyncEventDB {
  @PrimaryKey()
  late String id;
  late String recordType; // Ptp, Payment etc.
  late String syncStatus;
  late String? syncError;
}
