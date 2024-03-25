import "package:network/repository/models/result.dart";

import "../../data/model/performance_details_request_model.dart";
import "../../data/model/performance_details_response_model.dart";
import "../entities/performance_entity.dart";


abstract class PerformanceDetailsRepository {
  Future<Result<List<PerformanceDetailsEntity>?>> getReporteesPerformanceDetails(
        PerformanceDetailsRequestModel performanceDetailsRequestModel,
        String userId
      );
}
