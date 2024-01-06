
import "package:network/repository/models/result.dart";

import "../../data/model/online_call_model/online_call_response_model.dart";
import "../entities/call_status_entity.dart";

abstract class OnlineCallRepository{
  Future<Result<CallStatusEntity>> requestOnlineCall(
      {String? customerNumber, String? agentNumber});
}