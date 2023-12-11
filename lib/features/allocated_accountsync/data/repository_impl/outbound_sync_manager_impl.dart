import "dart:isolate";

import "package:flutter/cupertino.dart";
import "package:realm/realm.dart";

import "../../../../core/constants/app_constants.dart";
import "../datasource/outbound_sync_event_db_source_impl.dart";
import "../models/outbound_sync_event_db.dart";
import "../models/record_ptp_db.dart";
import "outbound_sync_event.dart";
import "payment_outbound_sync_event.dart";
import "ptp_outbound_sync_event.dart";

abstract class OutboundSyncManager {
  Future<void> execute();
}

class OutboundSyncManagerImpl implements OutboundSyncManager {
  late OutboundSyncEvent ptpOutboundSyncEvent;
  late OutboundSyncEvent paymentOutboundSyncEvent;
  late OutboundSyncEventDBSource dbSource;

  bool isStartSync = false;

  OutboundSyncManagerImpl({
    OutboundSyncEvent? ptpOutboundSyncEvent,
    OutboundSyncEvent? paymentOutboundSyncEvent,
    required this.dbSource,
  }) {
    this.ptpOutboundSyncEvent =
        ptpOutboundSyncEvent ?? PtpOutboundSyncEvent(dbSource: dbSource);
    this.paymentOutboundSyncEvent = paymentOutboundSyncEvent ??
        PaymentOutboundSyncEvent(dbSource: dbSource);
  }

  Future<void> execute() async {
    // Synchronization is in progress
    if (isStartSync) {
      return;
    }
    isStartSync = true;
    // final receivePort = ReceivePort();
    // await Isolate.spawn(startedSync, receivePort.sendPort);
    await _startedSync();
    isStartSync = false;
  }

  Future<void> _startedSync() async {
    //TODO: Remove it
    debugPrint("startedSync: start");
    dbSource.deleteAllOutboundSyncEvent();
    var unique = ObjectId().toString();
    dbSource.addPtpRecord(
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
    List<OutboundSyncEventDB> allSyncEvents = dbSource.getAllSyncEvents();
    List<OutboundSyncEventDB> pendingSyncEvents =
        _checkPending(syncEvents: allSyncEvents);
    // start iteration to get hpa number
    var awaitCount = 10;
    List<Future<void>> awaitList = [];
    for (var syncEvent in pendingSyncEvents) {
      // start all ptp sync for specific hpa number
      if (syncEvent.recordType == DatabaseConstants.ptp) {
        // start all payment sync for specific hpa number
        Future<void> value = ptpOutboundSyncEvent.execute(id: syncEvent.id);
        awaitList.add(value);
      } else if (syncEvent.recordType == DatabaseConstants.payment) {
        Future<void> value = paymentOutboundSyncEvent.execute(id: syncEvent.id);
        awaitList.add(value);
      }
      if (awaitList.length == awaitCount ||
          awaitList.length == pendingSyncEvents.length) {
        await Future.wait(awaitList);
        awaitList = [];
      }
    }
    // end iteration to get hpa number
    debugPrint("startedSync: end");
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
