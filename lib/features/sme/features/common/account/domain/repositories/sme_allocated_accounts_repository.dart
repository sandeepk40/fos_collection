import "package:network/repository/models/result.dart";

import "../../../../../../common/account/domain/entities/allocated_account_entity.dart";
import "../../../../../../common/account/domain/entities/allocated_account_request_entity.dart";

abstract class SmeAllocatedAccountsRepository {
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      AllocatedAccountsReqEntity? accountListingReqModel);
  AllocatedAccountEntity? fetchAccountForSelectedHPA(String? hpaNumber);
}
