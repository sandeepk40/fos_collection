import "../entities/allocated_account_entity.dart";
import "../entities/allocated_account_request_entity.dart";
import "package:network/repository/models/result.dart";

abstract class AllocatedAccountsRepository {
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      AllocatedAccountsReqEntity? accountListingReqModel);
  AllocatedAccountEntity? fetchAccountForSelectedHPA(String? hpaNumber);
  Future<void> updateAllocatedAccounts(
      {required String hpaNumber,
      int? contactNumberId,
      bool? invalidContactNumberStatus,
      int? addressId,
      bool? invalidAddressStatus,
      String? superVisorVisitStatus});
}
