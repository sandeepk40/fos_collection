import "package:database/collection/data_sync/models/constants.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";

import "../../../../non_customer_visit/data/data_source/non_customer_visit_api.dart";
import "../../../../non_customer_visit/data/model/non_customer_visit_request_model.dart";
import "../../domain/repository/outbound_sync_event.dart";

class NonCustomerVisitOutboundSyncEventImpl
    implements NonCustomerVisitOutboundSyncEvent {
  final OutboundSyncEventDBSource dbSource;
  final NonCustomerVisitApi api;

  NonCustomerVisitOutboundSyncEventImpl({
    required this.dbSource,
    required this.api,
  });

  @override
  Future<bool> execute({required String id}) async {
    try {
      final visit = dbSource.getNonCustomerVisit(id: id);
      if (visit == null) return false;

      await api.getNonCustomerVisit(
          requestValues: NonCustomerVisitRequestModel.toJson(
        visitType: visit.visitType ?? "",
        visitLocationName: visit.visitLocationName ?? "",
        address: visit.address ?? "",
        loanAccountNumber: visit.loanAccountNumber ?? "",
        latitude: visit.latitude ?? 0.0,
        longitude: visit.longitude ?? 0.0,
        visitDate: formatDateTime(visit.dateTime ?? DateTime.now()),
      ));

      await dbSource.updateSyncEvent(
        id: id,
        syncStatus: OutboundSyncEventDBConstants.completed,
      );

      return true;
    } catch (_) {
      await dbSource.updateSyncEvent(
        id: id,
        syncStatus: OutboundSyncEventDBConstants.failed,
        syncError: _.toString(),
      );
      return false;
    }
  }

  String formatDateTime(DateTime dt) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');

    final y = dt.year.toString();
    final m = twoDigits(dt.month);
    final d = twoDigits(dt.day);
    final h = twoDigits(dt.hour);
    final min = twoDigits(dt.minute);
    final s = twoDigits(dt.second);

    return "$y-$m-$d" + "T" + "$h:$min:$s";
  }
}
