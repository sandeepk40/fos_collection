import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_request_entity.dart';
import 'package:network/repository/models/result.dart';

abstract class AllocatedAccountsRepository {
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      {AllocatedAccountsReqEntity? accountListingReqModel});
}
