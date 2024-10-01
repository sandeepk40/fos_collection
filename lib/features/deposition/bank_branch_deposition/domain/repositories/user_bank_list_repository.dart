import "package:network/repository/models/result.dart";
import "../entities/mapped_bank_detail_entity.dart";

abstract class UserBankListRepository {
  Future<Result<List<MappedBankDetailEntity>>> getBankListMappedToUser(
      {required String branchCode});
}
