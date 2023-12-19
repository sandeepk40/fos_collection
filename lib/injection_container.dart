// import "package:get_it/get_it.dart";
// import "features/allocated_accountsync/data/repository_impl/outbound_sync_manager_impl.dart";

// final sl = GetIt.instance;

void init() {
  // sl.registerLazySingleton<Realm>(
  //   () => Realm(Configuration.local(
  //     [
  //       OutboundSyncEventDB.schema,
  //       RecordPtpDB.schema,
  //       RecordPtpFileDB.schema,
  //       CollectPaymentDB.schema,
  //       CollectPaymentTransactionDB.schema,
  //       CollectPaymentDenominationDB.schema,
  //       CollectPaymentReceiptNoDB.schema,
  //     ],
  //     schemaVersion: databaseSchemaVersion,
  //   )),
  // );
  //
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

  // sl.registerLazySingleton<IsolateOutboundSyncManager>(
  //     () => IsolateOutboundSyncManager());
}
