import "package:get_it/get_it.dart";
import "features/allocated_accountsync/data/datasource/outbound_sync_event_db_source_impl.dart";
import "features/allocated_accountsync/data/repository_impl/outbound_sync_manager_impl.dart";
import "features/allocated_accountsync/domain/repository/outbound_sync_manager.dart";

final sl = GetIt.instance;

void init() {
  // sl.registerFactory<RecordPtpApi>(
  //     () => RecordPtpApi(CollectionNetworkClient().dio));
  //
  // sl.registerSingleton<OutboundSyncEventDBSource>(OutboundSyncEventDBSourceImpl(
  //   realm: Realm(Configuration.local(
  //     [
  //       OutboundSyncEventDB.schema,
  //       RecordPtpDB.schema,
  //       RecordPaymentDB.schema,
  //       RecordPaymentTransactionDB.schema,
  //       RecordPaymentDenominationDB.schema,
  //     ],
  //     schemaVersion: databaseSchemaVersion,
  //   )),
  // ));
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

  sl.registerLazySingleton<IsolateOutboundSyncManager>(
          () => IsolateOutboundSyncManager());

  sl.registerLazySingleton<OutboundSyncManager>(
      () => OutboundSyncManagerImpl(dbSource: OutboundSyncEventDBSourceImpl()));
}
