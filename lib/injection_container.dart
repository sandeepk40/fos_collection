import "package:get_it/get_it.dart";
import "package:realm/realm.dart";
import "core/constants/app_constants.dart";
import "features/allocated_accountsync/data/datasource/outbound_sync_event_db_source_impl.dart";
import "features/allocated_accountsync/data/models/collect_payment_db.dart";
import "features/allocated_accountsync/data/models/collect_payment_receipt_no_db.dart";
import "features/allocated_accountsync/data/models/outbound_sync_event_db.dart";
import "features/allocated_accountsync/data/models/record_ptp_db.dart";
import "features/allocated_accountsync/data/repository_impl/outbound_sync_manager_impl.dart";
import "features/allocated_accountsync/data/repository_impl/payment_outbound_sync_event.dart";
import "features/allocated_accountsync/data/repository_impl/ptp_outbound_sync_event.dart";
import "features/allocated_accountsync/domain/repository/outbound_sync_event.dart";
import "features/allocated_accountsync/domain/repository/outbound_sync_manager.dart";
import "features/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "network/network_service.dart";

final sl = GetIt.instance;

void init() {
  sl.registerLazySingleton<Realm>(
    () => Realm(Configuration.local(
      [
        OutboundSyncEventDB.schema,
        RecordPtpDB.schema,
        RecordPtpFileDB.schema,
        CollectPaymentDB.schema,
        CollectPaymentTransactionDB.schema,
        CollectPaymentDenominationDB.schema,
        CollectPaymentReceiptNoDB.schema,
      ],
      schemaVersion: databaseSchemaVersion,
    )),
  );

  // sl.registerSingleton<OutboundSyncEventDBSource>(OutboundSyncEventDBSourceImpl(
  //   realm: sl(),
  // ));
  //
  // sl.registerFactory<RecordPtpApi>(
  //     () => RecordPtpApi(CollectionNetworkClient().dio));
  //
  // sl.registerFactory<PtpOutboundSyncEvent>(
  //     () => PtpOutboundSyncEventImpl(recordPtpApi: sl(), dbSource: sl()));
  //
  // sl.registerFactory<PaymentOutboundSyncEvent>(
  //     () => PaymentOutboundSyncEventImpl(dbSource: sl()));
  //
  // sl.registerLazySingleton<OutboundSyncManager>(() => OutboundSyncManagerImpl(
  //     ptpOutboundSyncEvent: sl(),
  //     paymentOutboundSyncEvent: sl(),
  //     dbSource: sl()));
  //
  // sl.registerLazySingleton<OutboundSyncManager>(() => OutboundSyncManagerImpl(
  //     dbSource: OutboundSyncEventDBSourceImpl(realm: sl<Realm>())));

  sl.registerLazySingleton<IsolateOutboundSyncManager>(
          () => IsolateOutboundSyncManager());
}
