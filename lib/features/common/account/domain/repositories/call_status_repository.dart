import "package:network/repository/models/result.dart";

import "../entities/call_status_entity.dart";

abstract class CallStatusRepository {
  Future<Result<CallStatusEntity>> getCallStatus({String? callerId});
}
