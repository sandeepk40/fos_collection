import "package:get_it/get_it.dart";

import "features/allocated_accountsync/data/datasource/outbound_sync_event_db_source_impl.dart";
import "features/allocated_accountsync/data/repository_impl/outbound_sync_manager_impl.dart";

final sl = GetIt.instance;

void init() {
  sl.registerLazySingleton<OutboundSyncEventDBSource>(
      () => OutboundSyncEventDBSourceImpl());
  sl.registerLazySingleton<OutboundSyncManager>(
      () => OutboundSyncManagerImpl(dbSource: sl()));
}
