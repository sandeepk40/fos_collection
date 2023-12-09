import "../../../../core/constants/app_constants.dart";
import "../datasource/outbound_sync_event_db_source_impl.dart";
import "../models/record_payment_db.dart";
import "outbound_sync_event.dart";

class PaymentOutboundSyncEvent implements OutboundSyncEvent {
  late OutboundSyncEventDBSourceImpl _dbSource;

  PaymentOutboundSyncEvent({OutboundSyncEventDBSourceImpl? dbSource}) {
    _dbSource = dbSource ?? OutboundSyncEventDBSourceImpl();
  }

  @override
  Future<void> execute({required String id}) async {
    // var paymentRecord = _dbSource.getPaymentRecords(id: id);
    // if (paymentRecord != null) {
        // Execute api
    // }
  }
}
