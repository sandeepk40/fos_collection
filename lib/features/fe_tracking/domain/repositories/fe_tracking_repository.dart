import "package:network/repository/models/result.dart";
import "../entities/fe_tracking_entity.dart";

abstract class FETrackingRepository {
  Future<Result<FETrackingDataEntity>> getFETrackingDetails(
      {required String userIds});
}
