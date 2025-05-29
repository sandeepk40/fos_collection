import "package:network/repository/models/result.dart";
import "../entities/activity_list_entity.dart";

abstract class ActivityListRepository {
  Future<Result<ActivityListEntity>> getActivityListResponse();
}
