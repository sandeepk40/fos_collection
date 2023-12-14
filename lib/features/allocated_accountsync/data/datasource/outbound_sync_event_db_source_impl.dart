import "package:realm/realm.dart";

import "../../../../core/constants/app_constants.dart";
import "../models/collect_payment_db.dart";
import "../models/collect_payment_receipt_no_db.dart";
import "../models/outbound_sync_event_db.dart";
import "../models/record_ptp_db.dart";

abstract class OutboundSyncEventDBSource {
  bool deleteAllOutboundSyncEvent();

  bool addPtpRecord({required RecordPtpDB dbModel});

  List<OutboundSyncEventDB> getPendingSyncEvents();

  bool updateSyncEvent(
      {required String id, required String syncStatus, String? syncError});

  RecordPtpDB? getPtpRecord({required String id});

  // bool deletePtpRecord({required RecordPtpDB dbModel});

  CollectPaymentDB? getPaymentRecord({required String id});

  bool updateReceiptNoToAssigned({required String receiptNo});
}

class OutboundSyncEventDBSourceImpl implements OutboundSyncEventDBSource {
  late Realm realm;

  OutboundSyncEventDBSourceImpl({Realm? realm}) {
    this.realm = realm ??
        Realm(Configuration.local(
          [
            OutboundSyncEventDB.schema,
            RecordPtpDB.schema,
            RecordPtpFileDB.schema,
            CollectPaymentDB.schema,
            CollectPaymentTransactionDB.schema,
            CollectPaymentDenominationDB.schema,
            CollectPaymentReceiptNoDB.schema,
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  @override
  bool deleteAllOutboundSyncEvent() {
    try {
      realm.write(() {
        realm.deleteAll<OutboundSyncEventDB>();
        realm.deleteAll<RecordPtpDB>();
      });
      return true;
    } catch (err) {
      return false;
    }
  }

  @override
  bool addPtpRecord({required RecordPtpDB dbModel}) {
    try {
      realm.write(() {
        realm.add(dbModel);
        realm.add(OutboundSyncEventDB(
            dbModel.id, DatabaseConstants.ptp, DatabaseConstants.created));
      });
      return true;
    } catch (err) {
      return false;
    }
  }

  @override
  List<OutboundSyncEventDB> getPendingSyncEvents() {
    return realm.query<OutboundSyncEventDB>(
        "syncStatus == \$0", [DatabaseConstants.created]).toList();
  }

  @override
  bool updateSyncEvent(
      {required String id, required String syncStatus, String? syncError}) {
    try {
      OutboundSyncEventDB? event = realm.find<OutboundSyncEventDB>(id);
      if (event != null) {
        realm.write(() {
          event.syncStatus = syncStatus;
          event.syncError = syncError;
        });
      }
      return true;
    } catch (err) {
      return false;
    }
  }

  //-------------

  @override
  RecordPtpDB? getPtpRecord({required String id}) {
    return realm.find<RecordPtpDB>(id);
  }

  /*
  @override
  bool deletePtpRecord({required RecordPtpDB dbModel}) {
    try {
      OutboundSyncEventDB? event = realm.find<OutboundSyncEventDB>(dbModel.id);
      realm.write(() {
        realm.delete(dbModel);
        if (event != null) {
          realm.delete(event);
        }
      });
      return true;
    } catch (err) {
      return false;
    }
  }
  */

  //-------------

  @override
  CollectPaymentDB? getPaymentRecord({required String id}) {
    return realm.find<CollectPaymentDB>(id);
  }

  @override
  bool updateReceiptNoToAssigned({required String receiptNo}) {
    try {
      CollectPaymentReceiptNoDB? dbModel =
          realm.find<CollectPaymentReceiptNoDB>(receiptNo);
      if (dbModel != null) {
        realm.write(() {
          dbModel.status = DatabaseConstants.assigned;
        });
      }
      return true;
    } catch (_) {
      return false;
    }
  }
}
