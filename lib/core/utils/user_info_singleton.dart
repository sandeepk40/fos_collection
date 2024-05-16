import "../../features/common/user/user_info_imports.dart";

class UserInfoSingleTon {
  UserInfoSingleTon._privateConstructor();

  static final UserInfoSingleTon _instance =
      UserInfoSingleTon._privateConstructor();

  factory UserInfoSingleTon() {
    return _instance;
  }

  UserRole? loggedInUserRole = UserRole.none;
  String? loggedInUserName = "";
}
