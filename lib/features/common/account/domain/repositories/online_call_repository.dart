
import "package:network/repository/models/result.dart";

import "../../data/model/online_call_model/online_call_response_model.dart";

abstract class OnlineCallRepository{
  Future<Result<OnlineCallResponseModel>> requestOnlineCall(
      {String? customerNumber, String? agentNumber});
}