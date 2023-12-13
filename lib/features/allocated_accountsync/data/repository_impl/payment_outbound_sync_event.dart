import "../datasource/outbound_sync_event_db_source_impl.dart";
import '../../domain/repository/outbound_sync_event.dart';

class PaymentOutboundSyncEventImpl implements PaymentOutboundSyncEvent {
  late OutboundSyncEventDBSource dbSource;

  PaymentOutboundSyncEventImpl({required this.dbSource});

  @override
  Future<void> execute({required String id}) async {
    var paymentRecord = dbSource.getPaymentRecord(id: id);
    if (paymentRecord != null) {
      // Execute api
    }
  }
}
