import "package:database/collection/data_sync/models/constants.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/outbound_sync_event_db.dart";

import "../../domain/repository/outbound_sync_manager.dart";
import "../../domain/repository/outbound_sync_event.dart";

class OutboundSyncManagerImpl implements OutboundSyncManager {
  late PtpOutboundSyncEvent ptpOutboundSyncEvent;
  late PaymentOutboundSyncEvent paymentOutboundSyncEvent;
  late PostEventOutboundSyncEvent postEventOutboundSyncEvent;
  late MediaUploadOutboundSyncEvent mediaUploadOutboundSyncEvent;
  late NonCustomerVisitOutboundSyncEvent nonCustomerVisitOutboundSyncEvent;
  late OutboundSyncEventDBSource dbSource;

  OutboundSyncManagerImpl({
    required this.ptpOutboundSyncEvent,
    required this.paymentOutboundSyncEvent,
    required this.postEventOutboundSyncEvent,
    required this.mediaUploadOutboundSyncEvent,
    required this.nonCustomerVisitOutboundSyncEvent,
    required this.dbSource,
  });

  @override
  Future<bool> execute({Function(OutboundSyncStatus status)? sendInfo}) async {
    // check is there any pending event id available
    List<OutboundSyncEventDB> pendingSyncEvents = dbSource
        .getPendingSyncEvents();
    if (pendingSyncEvents.isNotEmpty) {
      sendInfo?.call(OutboundSyncStatus.started);
    } else {
      sendInfo?.call(OutboundSyncStatus.alreadySynced);
      return true;
    }
    if (await _getMediaFilesFromDb(pendingSyncEvents) == false) {
      sendInfo?.call(OutboundSyncStatus.failed);
      return false;
    }
    // start iteration to get event id
    var awaitCount = 5;
    List<Future<bool>> awaitList = [];
    bool anyFailure = false;
    for (var index = 0; index < pendingSyncEvents.length; index++) {
      var syncEvent = pendingSyncEvents[index];

      // start all ptp sync for specific hpa number
      if (syncEvent.recordType == OutboundSyncEventDBConstants.ptp) {
        // start all payment sync for specific hpa number
        Future<bool> value = ptpOutboundSyncEvent.execute(id: syncEvent.id);
        awaitList.add(value);
      } else if (syncEvent.recordType == OutboundSyncEventDBConstants.payment) {
        Future<bool> value = paymentOutboundSyncEvent.execute(id: syncEvent.id);
        awaitList.add(value);
      } else if (syncEvent.recordType ==
          OutboundSyncEventDBConstants.postEvent) {
        Future<bool> value = postEventOutboundSyncEvent.execute(
          id: syncEvent.id,
        );
        awaitList.add(value);
      } else if (syncEvent.recordType ==
          OutboundSyncEventDBConstants.postEvent) {
        Future<bool> value = postEventOutboundSyncEvent.execute(
          id: syncEvent.id,
        );
        awaitList.add(value);
      } else if (syncEvent.recordType ==
          OutboundSyncEventDBConstants.nonCustomerVisit) {
        Future<bool> value = nonCustomerVisitOutboundSyncEvent.execute(
          id: syncEvent.id,
        );
        awaitList.add(value);
      }

      if (awaitList.length == awaitCount ||
          (index + 1) == pendingSyncEvents.length) {
        await Future.wait(awaitList).then((values) {
          if (values.any((e) => e == false)) {
            anyFailure = true;
          }
        });
        awaitList = [];
        if ((index + 1) == pendingSyncEvents.length) {
          await dbSource.deleteAllOutboundSyncEvent();
          if (anyFailure) {
            sendInfo?.call(OutboundSyncStatus.failed);
            return false;
          } else {
            sendInfo?.call(OutboundSyncStatus.finished);
            return true;
          }
        }
      }
    }
    return true;
    // end iteration to get event id
    // debugPrint("startedSync: end");
  }

  Future<bool> _getMediaFilesFromDb(
    List<OutboundSyncEventDB> pendingSyncEvents,
  ) async {
    var awaitCount = 5;
    List<Future<bool>> awaitList = [];
    bool anyFailure = false;
    for (var index = 0; index < pendingSyncEvents.length; index++) {
      var syncEvent = pendingSyncEvents[index];
      Future<bool> value = mediaUploadOutboundSyncEvent.execute(
        id: syncEvent.id,
        recordType: syncEvent.recordType,
      );
      awaitList.add(value);
      if (awaitList.length == awaitCount ||
          (index + 1) == pendingSyncEvents.length) {
        await Future.wait(awaitList).then((values) {
          if (values.any((e) => e == false)) {
            anyFailure = true;
          }
        });
        awaitList = [];
        if ((index + 1) == pendingSyncEvents.length) {
          if (anyFailure) {
            return false;
          } else {
            return true;
          }
        }
      }
    }
    return true;
  }
}
