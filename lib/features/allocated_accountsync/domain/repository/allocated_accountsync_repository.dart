import 'package:network/repository/models/result.dart';
import 'package:fos_collection/features/allocated_accountsync/domain/entities/allocated_account_offline_entity.dart';

abstract class AllocatedAccountSyncRepository {
  Future<Result<AllocatedAccountOfflineDataEntity>> fetchAllocatedAccountsForOffline(
      String allocationUser,
      DateTime? lastSyncDate,
      int pageNumber,
      int pageSize);
  bool clearOutDatedAccountsFromDB(DateTime lastSyncDate);
}
