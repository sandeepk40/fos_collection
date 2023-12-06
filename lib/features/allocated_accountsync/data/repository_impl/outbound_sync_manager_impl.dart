import "../datasource/outbound_sync_event_db_source_impl.dart";
import "outbound_sync_event.dart";
import "payment_outbound_sync_event.dart";
import "ptp_outbound_sync_event.dart";

class OutboundSyncManagerImpl implements OutboundSyncEvent {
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

  @override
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

    // start iteration to get hpa number

    // check to if we can start ptp sync

    // start all ptp sync for specific hpa number

    // check to if we can start payment sync

    // start all payment sync for specific hpa number

    // check to delete outbound sync record if all event sync without any failure

    // end iteration to get hpa number
  }
}
