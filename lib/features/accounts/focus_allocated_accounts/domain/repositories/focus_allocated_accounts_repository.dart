import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_request_entity.dart";

// import "../entities/allocated_account_entity.dart";
// import "../entities/allocated_account_request_entity.dart";
import "package:network/repository/models/result.dart";

abstract class FocusAllocatedAccountsRepository {
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      AllocatedAccountsReqEntity accountListingReqModel);
}
