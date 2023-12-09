import "package:flutter/cupertino.dart";
import "package:realm/realm.dart";

import "../../../../core/constants/app_constants.dart";
import "../models/outbound_sync_event_db.dart";
import "../models/record_payment_db.dart";
import "../models/record_ptp_db.dart";

abstract class OutboundSyncEventDBSource {}

class OutboundSyncEventDBSourceImpl implements OutboundSyncEventDBSource {
  late Realm realm;

  OutboundSyncEventDBSourceImpl({Realm? realm}) {
    this.realm = realm ??
        Realm(Configuration.local(
          [
            OutboundSyncEventDB.schema,
            RecordPtpDB.schema,
            RecordPaymentDB.schema,
            RecordPaymentTransactionDB.schema,
            RecordPaymentDenominationDB.schema,
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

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

  bool addPtpRecord({required RecordPtpDB dbModel}) {
    try {
      realm.write(() => realm.add(dbModel));
      realm.write(() => realm.add(OutboundSyncEventDB(
          dbModel.id, DatabaseConstants.ptp, DatabaseConstants.created)));
      return true;
    } catch (err) {
      return false;
    }
  }

  List<OutboundSyncEventDB> getAllSyncEvents() {
    return realm.all<OutboundSyncEventDB>().toList();
  }

  bool updateSyncEvent({
    required String id,
    required String syncStatus,
    String? syncError,
  }) {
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

  RecordPtpDB? getPtpRecord({required String id}) {
    return realm.find<RecordPtpDB>(id);
  }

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

//-------------
}
