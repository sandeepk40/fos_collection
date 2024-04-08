import "package:network/repository/models/result.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../entities/my_teams_data.dart";

abstract class MyTeamsRepository {
  Future<Result<MyTeamsData?>> getMyTeamsDetails(String userId,
      UserType userType, UserRole userRole, UserAccessType userAccessType);
}
