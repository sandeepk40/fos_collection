import "../../features/common/user/user_info_imports.dart";

class UserSessionInfo {
  UserSessionInfo._privateConstructor();

  static final UserSessionInfo _instance =
      UserSessionInfo._privateConstructor();

  factory UserSessionInfo() {
    return _instance;
  }

  UserRole? loggedInUserRole = UserRole.none;
  String? loggedInUserName = "";
  UserInfoEntity userInfoEntity = UserInfoEntity();
}
