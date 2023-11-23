import "package:fos_collection/features/account_details/data/model/online_call_request_model.dart";

import "../entities/account_details_entity.dart";
import "package:network/repository/models/result.dart";

abstract class OnlineCallRepository {
  Future<Result<AccountDetailsEntity>> makeOnlineCall(
      {OnlineCallRequestModel? onlineCallRequestModel});
}
