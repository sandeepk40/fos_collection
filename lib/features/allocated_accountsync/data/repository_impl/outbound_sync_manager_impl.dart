import "../datasource/outbound_sync_event_db_source_impl.dart";
import "../models/outbound_sync_event_db.dart";
import "../models/record_ptp_db.dart";
import "outbound_sync_event.dart";
import "payment_outbound_sync_event.dart";
import "ptp_outbound_sync_event.dart";
import "../models/record_payment_db.dart";

class OutboundSyncManagerImpl {
  late OutboundSyncEvent ptpOutboundSyncEvent;
  late OutboundSyncEvent paymentOutboundSyncEvent;
  late OutboundSyncEventDBSource dbSource;

  bool isStartSync = false;

  OutboundSyncManagerImpl(
      {OutboundSyncEvent? ptpOutboundSyncEvent,
      OutboundSyncEvent? paymentOutboundSyncEvent,
      OutboundSyncEventDBSource? dbSource}) {
    this.ptpOutboundSyncEvent = ptpOutboundSyncEvent ?? PtpOutboundSyncEvent();
    this.paymentOutboundSyncEvent =
        paymentOutboundSyncEvent ?? PaymentOutboundSyncEvent();
    this.dbSource = dbSource ?? OutboundSyncEventDBSourceImpl();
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
    // check is there any pending hpa number available
    List<OutboundSyncEventDB> pendingSyncEvents = dbSource.getAllSyncEvents();
    // start iteration to get hpa number
    for (var element in pendingSyncEvents) {
      // start all ptp sync for specific hpa number
      ptpOutboundSyncEvent.execute(hpaNumber: element.hpaNo);
      // start all payment sync for specific hpa number
      paymentOutboundSyncEvent.execute(hpaNumber: element.hpaNo);
      // check to delete outbound sync record if all event sync without any failure
    }
    // end iteration to get hpa number
  }



}
