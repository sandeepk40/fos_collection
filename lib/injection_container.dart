import "package:get_it/get_it.dart";
import "package:realm/realm.dart";
import "core/constants/app_constants.dart";
import "features/allocated_accountsync/data/models/collect_payment_db.dart";
import "features/allocated_accountsync/data/models/collect_payment_receipt_no_db.dart";
import "features/allocated_accountsync/data/models/outbound_sync_event_db.dart";
import "features/allocated_accountsync/data/models/ptp_mom_config_collections_data_db.dart";
import "features/allocated_accountsync/data/models/ptp_mom_disposition_data_db.dart";
import "features/allocated_accountsync/data/models/record_ptp_db.dart";
import "features/allocated_accountsync/data/repository_impl/outbound_sync_manager_impl.dart";

final sl = GetIt.instance;

void init() {
  sl.registerLazySingleton<Realm>(
    () => Realm(Configuration.local(
      [
        PTPMOMDispositionDataDB.schema,
        PTPMOMSubDispositionDataDB.schema,
        PTPMOMConfigCollectionsDataDB.schema,
        ConfigurationsResponseListDataDB.schema,
        CollectPaymentReceiptNoDB.schema,
        OutboundSyncEventDB.schema,
        RecordPtpDB.schema,
        RecordPtpFileDB.schema,
        CollectPaymentDB.schema,
        CollectPaymentTransactionDB.schema,
        CollectPaymentDenominationDB.schema,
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
