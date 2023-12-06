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
          ],
          schemaVersion: databaseSchemaVersion,
        ));
  }
}
