import "../../../../core/constants/app_constants.dart";
import "../datasource/outbound_sync_event_db_source_impl.dart";
import "../models/outbound_sync_event_db.dart";
import "../models/record_ptp_db.dart";
import "outbound_sync_event.dart";
import "payment_outbound_sync_event.dart";
import "ptp_outbound_sync_event.dart";
import "../models/record_payment_db.dart";
import "package:realm/realm.dart";

class OutboundSyncManagerImpl {
  late OutboundSyncEvent ptpOutboundSyncEvent;
  late OutboundSyncEvent paymentOutboundSyncEvent;
  late OutboundSyncEventDBSourceImpl _dbSource;

  bool isStartSync = false;

  OutboundSyncManagerImpl({
    OutboundSyncEvent? ptpOutboundSyncEvent,
    OutboundSyncEvent? paymentOutboundSyncEvent,
    OutboundSyncEventDBSourceImpl? dbSource,
  }) {
    var newDbSource = OutboundSyncEventDBSourceImpl();
    this.ptpOutboundSyncEvent =
        ptpOutboundSyncEvent ?? PtpOutboundSyncEvent(dbSource: newDbSource);
    this.paymentOutboundSyncEvent = paymentOutboundSyncEvent ??
        PaymentOutboundSyncEvent(dbSource: newDbSource);
    _dbSource = dbSource ?? newDbSource;
  }

  Future<void> execute() async {
    // Synchronization is in progress
    if (isStartSync) {
      return;
    }
    isStartSync = true;
    await _startedSync();
    isStartSync = false;
  }

  Future<void> _startedSync() async {
    //TODO: Remove it
    _dbSource.deleteAllOutboundSyncEvent();
    var unique = ObjectId().toString();
    _dbSource.addPtpRecord(
      dbModel: RecordPtpDB(
        unique,
        "hpaNumber1",
        "contactMode1",
        "disposition1",
        "actionCode1",
        "customerEmail1",
        "clusterId1",
        "customerName1",
      ),
    );
    //<-
    // check is there any pending hpa number available
    List<OutboundSyncEventDB> allSyncEvents = _dbSource.getAllSyncEvents();
    List<OutboundSyncEventDB> pendingSyncEvents =
        _checkPending(syncEvents: allSyncEvents);
    // start iteration to get hpa number
    for (var syncEvent in pendingSyncEvents) {
      // start all ptp sync for specific hpa number
      if (syncEvent.recordType == DatabaseConstants.ptp) {
        // start all payment sync for specific hpa number
        ptpOutboundSyncEvent.execute(id: syncEvent.id);
      } else if (syncEvent.recordType == DatabaseConstants.payment) {
        paymentOutboundSyncEvent.execute(id: syncEvent.id);
      }
    }
    // end iteration to get hpa number
  }

  List<OutboundSyncEventDB> _checkPending(
      {required List<OutboundSyncEventDB> syncEvents}) {
    List<OutboundSyncEventDB> pendingRecords = [];
    for (var element in syncEvents) {
      if (element.syncStatus == DatabaseConstants.created) {
        pendingRecords.add(element);
      }
    }
    return pendingRecords;
  }
}
