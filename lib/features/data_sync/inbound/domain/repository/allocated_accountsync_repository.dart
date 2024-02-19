import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:network/repository/models/result.dart";
import "../../../../accounts/account_details/domain/entities/payment_history_entity.dart";
import '../entities/allocated_account_offline_entity.dart';

abstract class AllocatedAccountSyncRepository {
  Future<Result<AllocatedAccountOfflineDataEntity>>
      fetchAllocatedAccountsForOffline(
          DateTime? lastSyncDate, int pageNumber, int pageSize);

  Future<bool> clearOutDatedAccountsFromDB(DateTime lastSyncDate);

  Future<Result<void>> fetchPaymentHistory(
      List<String> hpaNumbers, String branchCode);
}
