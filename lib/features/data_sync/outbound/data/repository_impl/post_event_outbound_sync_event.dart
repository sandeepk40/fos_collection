import "dart:convert";
import "package:database/collection/data_sync/models/constants.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../accounts/account_details/data/model/record_print_request_model.dart";
import "../../../../accounts/account_details/domain/repositories/record_payment_print_repository.dart";
import "../../domain/repository/outbound_sync_event.dart";

class PostEventOutboundSyncEventImpl implements PostEventOutboundSyncEvent {
  late RecordPaymentPrintRepository recordPaymentPrintRepository;
  late OutboundSyncEventDBSource dbSource;

  PostEventOutboundSyncEventImpl({
    required this.dbSource,
    required this.recordPaymentPrintRepository,
  });

  @override
  Future<bool> execute({required String id}) async {
    try {
      var dbModel = dbSource.getPendingPostCallEvents(id: id);
      if (dbModel != null) {
        if (dbModel.apiName == APIName.recordPrint.name) {
          await recordPaymentPrintRepository.paymentRecordReceipt(
              recordPrintRequestModel: RecordPrintRequestModel.fromJson(
                  json.decode(dbModel.apiResponse ?? "")));
          await dbSource.updateSyncEvent(
            id: id,
            syncStatus: OutboundSyncEventDBConstants.completed,
          );
          return true;
        }
      }
    } catch (_) {
      return false;
    }
    return false;
  }
}
