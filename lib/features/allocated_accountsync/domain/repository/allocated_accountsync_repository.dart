import "package:network/repository/models/result.dart";
import "../entities/allocated_account_offline_entity.dart";

abstract class AllocatedAccountSyncRepository {
  Future<Result<AllocatedAccountOfflineDataEntity>> fetchAllocatedAccountsForOffline(
      DateTime? lastSyncDate,
      int pageNumber,
      int pageSize);
  bool clearOutDatedAccountsFromDB(DateTime lastSyncDate);
}
