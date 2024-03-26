import "package:network/repository/models/result.dart";
import "../entities/call_status_entity.dart";

abstract class OnlineCallRepository {
  Future<Result<CallStatusEntity>> requestOnlineCall(
      {String? customerNumber, String? agentNumber});
}
