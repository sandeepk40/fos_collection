import "package:network/repository/models/result.dart";

import "../../../common/user/domain/entities/user_info_entity.dart";
import "../entities/home_screen_entity.dart";

abstract class DashboardRepository {
  Future<Result<HomeScreenEntity>> fetchDashboardDetails(
    UserType userType,
    String empId,
    UserAccessType userAccessType,
    bool isSuperVisor,
  );
}
