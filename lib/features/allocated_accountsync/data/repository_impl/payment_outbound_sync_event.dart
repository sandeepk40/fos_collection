import "../../../../core/constants/app_constants.dart";
import "../datasource/outbound_sync_event_db_source_impl.dart";
import "../models/record_payment_db.dart";
import "outbound_sync_event.dart";

class PaymentOutboundSyncEvent implements OutboundSyncEvent {
  late OutboundSyncEventDBSource dbSource;

  PaymentOutboundSyncEvent({OutboundSyncEventDBSource? dbSource}) {
    this.dbSource = dbSource ?? OutboundSyncEventDBSourceImpl();
  }

  @override
  Future<void> execute({required String hpaNumber}) async {
    var paymentRecords = dbSource.getPaymentRecords(hpaNumber: hpaNumber);
    // check to if we can start payment sync
    List<RecordPaymentDB> pendingSyncPaymentEvents =
        _checkPendingPaymentSync(records: paymentRecords);
    // Execute api
  }

  List<RecordPaymentDB> _checkPendingPaymentSync(
      {required List<RecordPaymentDB> records}) {
    List<RecordPaymentDB> pendingRecords = [];
    for (var element in records) {
      if (element.syncStatus == DbConstants.created) {
        pendingRecords.add(element);
      }
    }
    return pendingRecords;
  }
}
