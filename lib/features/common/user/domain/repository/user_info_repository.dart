import "package:network/repository/models/result.dart";
import "../entities/user_info_entity.dart";

abstract class UserInfoRepository {
  Future<Result<UserInfoEntity>> fetchUserInfoData();
  Future<UserInfoEntity> getUserInfo();
}
