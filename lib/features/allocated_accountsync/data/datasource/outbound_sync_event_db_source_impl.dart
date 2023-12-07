import "package:realm/realm.dart";

import "../../../../core/constants/app_constants.dart";
import "../models/outbound_sync_event_db.dart";
import "../models/record_payment_db.dart";
import "../models/record_ptp_db.dart";

abstract class OutboundSyncEventDBSource {
  List<OutboundSyncEventDB> getAllSyncEvents();

  OutboundSyncEventDB? addPtpRecord({required RecordPtpDB dbModel});

    List<RecordPtpDB> getPtpRecords({required String hpaNumber});

  bool deletePtpRecord({required RecordPtpDB dbModel});

  RecordPtpDB updatePtpRecord({required RecordPtpDB dbModel});

  List<RecordPaymentDB> getPaymentRecords({required String hpaNumber});

  RecordPaymentDB updatePaymentRecord({required RecordPaymentDB dbModel});

  bool deletePaymentRecord({required RecordPaymentDB dbModel});
}

class OutboundSyncEventDBSourceImpl implements OutboundSyncEventDBSource {
  late Realm realm;

  OutboundSyncEventDBSourceImpl({Realm? realm}) {
    this.realm = realm ??
        Realm(Configuration.local(
          [
            OutboundSyncEventDB.schema,
            RecordPtpDB.schema,
            RecordPaymentDB.schema,
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }

  OutboundSyncEventDB? addPtpRecord({required RecordPtpDB dbModel}) {
    if (dbModel.hpaNumber.isNotEmpty) {
      return null;
    }
    var outboundSyncEvent =
        realm.find<OutboundSyncEventDB>(dbModel.hpaNumber);
    if (outboundSyncEvent != null) {
      outboundSyncEvent.ptpRecords.add(dbModel);
    } else {
      outboundSyncEvent = OutboundSyncEventDB(dbModel.hpaNumber,
          ptpRecords: [], paymentRecords: []);
    }
    return realm.add(outboundSyncEvent, update: true);
  }

  @override
  List<OutboundSyncEventDB> getAllSyncEvents() {
    return realm.all<OutboundSyncEventDB>().toList();
  }

  @override
  List<RecordPtpDB> getPtpRecords({required String hpaNumber}) {
    return realm.query<RecordPtpDB>("hpaNumber == \$0", [hpaNumber]).toList();
  }

  @override
  bool deletePtpRecord({required RecordPtpDB dbModel}) {
    return _delete(dbModel);
  }

  @override
  RecordPtpDB updatePtpRecord({required RecordPtpDB dbModel}) {
    return _update(dbModel);
  }

  @override
  List<RecordPaymentDB> getPaymentRecords({required String hpaNumber}) {
    return realm
        .query<RecordPaymentDB>("hpaNumber == \$0", [hpaNumber]).toList();
  }

  @override
  bool deletePaymentRecord({required RecordPaymentDB dbModel}) {
    return _delete(dbModel);
  }

  @override
  RecordPaymentDB updatePaymentRecord({required RecordPaymentDB dbModel}) {
    return _update(dbModel);
  }

  // private methods
  bool _delete<T extends RealmObjectBase>(T object) {
    try {
      realm.delete(object);
      return true;
    } catch (_) {
      return false;
    }
  }

  T _update<T extends RealmObject>(T object) {
    return realm.add(object, update: true);
  }
}
