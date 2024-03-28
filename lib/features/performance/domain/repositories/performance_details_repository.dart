import "package:network/repository/models/result.dart";

import "../../../common/user/domain/entities/user_info_entity.dart";
import "../entities/performance_table_entity.dart";


abstract class PerformanceDetailsRepository {
  Future<Result<PerformanceTableEntity?>> getReporteesPerformanceDetails(
        String userId,
        UserType userType,
        UserRole userRole,
        UserAccessType userAccessType
      );
}
