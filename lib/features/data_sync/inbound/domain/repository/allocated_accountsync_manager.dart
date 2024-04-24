import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:storage/storage.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../common/user/data/repository_impl/user_info_repository_impl.dart";
import "../../../../common/user/domain/repository/user_info_repository.dart";
import "../../data/repository_impl/allocated_accountsync_manager_impl.dart";
import "../../data/repository_impl/allocated_accountsync_repository_impl.dart";
import "allocated_accountsync_repository.dart";

abstract class AllocatedAccountSyncManager {
  static final AllocatedAccountSyncManager shared =
      AllocatedAccountSyncManagerImpl(
          accountSyncRepository: AllocatedAccountSyncRepositoryImpl(),
          userInfoRepository: UserInfoRepositoryImpl(),
          allocatedAccountSyncDBSource: AllocatedAccountSyncDBSourceImpl(
              buildNumber: databaseSchemaVersion),
          storage: Storage.localManager);

  Future<void> startAccountSync();
}
