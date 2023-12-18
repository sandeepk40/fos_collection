import "package:fos_collection/features/allocated_accountsync/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "package:get_it/get_it.dart";
import "package:realm/realm.dart";
import "../../../../core/constants/app_constants.dart";
import "../../../../injection_container.dart";
import "../../domain/repository/outbound_sync_manager.dart";
import "../../domain/repository/ptp_mom_master_data_repository.dart";
import "../datasource/outbound_sync_event_db_source_impl.dart";
import "../datasource/ptp_mom_master_data_db_source_impl.dart";
import "../models/outbound_sync_event_db.dart";
import "../../domain/repository/outbound_sync_event.dart";
import "../models/record_ptp_db.dart";
import "payment_outbound_sync_event.dart";
import "ptp_outbound_sync_event.dart";

class IsolateOutboundSyncManager {
  bool isStartSync = false;

  Future<void> executeOutbound() async {
    if (isStartSync == false) {
      isStartSync = true;
      // final receivePort = ReceivePort();
      // await Isolate.spawn(executeOutboundStart, [sl, receivePort.sendPort]);
      // receivePort.listen((message) {
      //   isStartSync = false;
      // });
      await executeOutboundStart([sl]);
      isStartSync = false;
    }
  }

  Future<void> executeOutboundStart(List<dynamic> args) async {
    // SendPort sendPort = args[1];
    var sharedSL = args[0] as GetIt;
    OutboundSyncEventDBSource dataSource =
        OutboundSyncEventDBSourceImpl(realm: sharedSL<Realm>());
    OutboundSyncManager manager = OutboundSyncManagerImpl(
        dbSource: dataSource,
        ptpOutboundSyncEvent: PtpOutboundSyncEventImpl(dbSource: dataSource),
        paymentOutboundSyncEvent: PaymentOutboundSyncEventImpl(
            masterRepository: PTPMOMMasterDataRepositoryImpl(
                dataSource:
                    PTPMOMMasterDataDBSourceImpl(realm: sharedSL<Realm>())),
            dbSource: dataSource));
    await manager.execute();
    // sendPort.send(true);
  }
}

class OutboundSyncManagerImpl implements OutboundSyncManager {
  late PtpOutboundSyncEvent ptpOutboundSyncEvent;
  late PaymentOutboundSyncEvent paymentOutboundSyncEvent;
  late OutboundSyncEventDBSource dbSource;

  // bool isStartSync = false;

  OutboundSyncManagerImpl({
    required this.ptpOutboundSyncEvent,
    required this.paymentOutboundSyncEvent,
    required this.dbSource,
  });

  @override
  Future<void> execute() async {
    // Synchronization is in progress
    // if (isStartSync) {
    //   return;
    // }
    // isStartSync = true;
    await _startedSync();
    // isStartSync = false;
  }

  Future<void> _startedSync() async {
    //TODO: Remove it
    // debugPrint("startedSync: start");
    // dbSource.deleteAllOutboundSyncEvent();
    // var unique = ObjectId().toString();
    // dbSource.addPtpRecord(
    //   dbModel: RecordPtpDB(
    //     unique,
    //     "hpaNumber1",
    //     "contactMode1",
    //     "disposition1",
    //     "actionCode1",
    //     "customerEmail1",
    //     "clusterId1",
    //     "customerName1",
    //   ),
    // );
    //<-
    // check is there any pending hpa number available
    List<OutboundSyncEventDB> pendingSyncEvents =
        dbSource.getPendingSyncEvents();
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
    // debugPrint("startedSync: end");
  }
}
