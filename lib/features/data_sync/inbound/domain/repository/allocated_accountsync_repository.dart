import "package:network/repository/models/result.dart";
import "../entities/account_last_sync_details_entity.dart";
import "../entities/allocated_account_offline_entity.dart";

abstract class AllocatedAccountSyncRepository {
  Future<Result<AllocatedAccountOfflineDataEntity>>
      fetchAllocatedAccountsForOffline(
          DateTime? lastSyncDate, int pageNumber, int pageSize, String userIds);

  Future<bool> clearOutDatedAccountsFromDB(DateTime lastSyncDate);

  Future<Result<void>> fetchPaymentHistory(
      List<String> hpaNumbers, String branchCode);

  Future<Result<AccountLastSyncDetailsEntity>> fetchAccountLastSync();
}
