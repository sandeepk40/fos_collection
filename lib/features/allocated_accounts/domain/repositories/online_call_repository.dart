
import "../../data/model/online_call_model/online_call_response_model.dart";

abstract class OnlineCallRepository{
  Future<OnlineCallResponseModel> requestOnlineCall(
      {String? customerNumber, String? agentNumber});
}