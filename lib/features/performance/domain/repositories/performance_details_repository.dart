import "package:network/repository/models/result.dart";

import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../data/model/performance_details_request_model.dart";
import "../../data/model/performance_details_response_model.dart";
import "../entities/performance_entity.dart";
import "../entities/performance_table_entity.dart";


abstract class PerformanceDetailsRepository {
  Future<Result<PerformanceTableEntity?>> getReporteesPerformanceDetails(
        PerformanceDetailsRequestModel performanceDetailsRequestModel,
        String userId,
        UserType userType,
        UserRole userRole,
        UserAccessType userAccessType
      );
}
