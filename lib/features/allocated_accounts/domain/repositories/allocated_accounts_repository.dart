import "../../../account_details/data/model/online_call_response_model.dart";
import "../entities/allocated_account_entity.dart";
import "../entities/allocated_account_request_entity.dart";
import "package:network/repository/models/result.dart";

abstract class AllocatedAccountsRepository {
  Future<Result<AllocatedAccountDataEntity>> fetchAllocatedAccounts(
      AllocatedAccountsReqEntity? accountListingReqModel);
  Future<OnlineCallResponseModel> requestOnlineCall({String? customerNumber, String? agentNumber});
}
