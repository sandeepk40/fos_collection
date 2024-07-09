import "dart:convert";

import "package:database/user/user_account_database_connector.dart";
import "package:database/user/user_account_database_connectorImpl.dart";
import "package:database/user/user_profile_db.dart";
import "package:network/assets/constants.dart";
import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";
import "package:storage/storage.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/user_info_entity.dart";
import "../../domain/repository/user_info_repository.dart";
import "../../domain/user_info_enum_extensions.dart";
import "../datasource/remote/user_info_api.dart";
import "../models/user_info_response_model.dart";

class UserInfoRepositoryImpl extends UserInfoRepository {
  late Storage _secureStorage;
  final NetworkConnectivityInfo? networkInfo;
  late UserInfoApi _userInfoApi;
  late UserAccountDatabaseConnector _userAccountDatabaseConnector;

  UserInfoRepositoryImpl({
    this.networkInfo,
    UserAccountDatabaseConnector? userAccountDatabaseConnector,
    UserInfoApi? userInfoApi,
  }) {
    _userAccountDatabaseConnector = userAccountDatabaseConnector ??
        UserAccountDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);
    _userInfoApi = userInfoApi ?? UserInfoApi(CollectionNetworkClient().dio);
    _secureStorage = Storage.secureManager;
  }

  Future<bool> _setUserVerticalCodeInSecureStorage({required String verticalCode}) async {
    try {
      await _secureStorage.setItem(key: USER_VERTICAL_CODE, value: verticalCode);
      return true;
    } on Exception catch (_) {
      return false;
    }
  }

  @override
  Future<Result<UserInfoEntity>> fetchUserInfoData() async {
    try {
      UserInfoResponseModel response =
          await _userInfoApi.fetchLandingCollectionsData();
      switch (checkResponseStatus(response.status!)) {
        case APIStatus.success:
          UserData? userData = response.data?.userData;
          UserType userType = _getUserType(userData?.verticalCode ?? "BLM");
          String userRole = userType.userStatus.name;
          String verticalCode =
              userData?.verticalCode?.toLowerCase() ?? UserType.blm.name;
          await _setUserVerticalCodeInSecureStorage(
              verticalCode: verticalCode);
          final userProfileData =
              await _userAccountDatabaseConnector.updateUserProfileData(
            sub: userData?.empCode ?? "",
            verticalCode: verticalCode,
            userRole: userRole,
            mobileNo: userData?.mobileNo ?? "",
            designationCode: userData?.designationCode ?? "",
            branchCode: userData?.branchCode ?? "",
            reportingTo: userData?.reportingTo ?? "",
            reporteesList: [],
          );
          if (!userProfileData) {
            return Result.apiFailure(kUserDataStorageFailure);
          }
          final userEntity = await getUserInfo();
          return Result.success(userEntity);
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<UserInfoEntity> getUserInfo() async {
    try {
      UserProfileDB userInfo = _userAccountDatabaseConnector.queryUserInfo();
      return _fetchUserInfo(userInfo);
    } catch (e) {
      return UserInfoEntity();
    }
  }

  UserInfoEntity _fetchUserInfo(UserProfileDB userData) {
    UserRole? userRole;
    UserType? userType;
    if (UserRole.values.any((element) => element.name == userData.userRole)) {
      userRole = UserRole.values
          .firstWhere((element) => element.name == userData.userRole);
    }
    if (UserType.values
        .any((element) => element.name == userData.verticalCode)) {
      userType = UserType.values
          .firstWhere((element) => element.name == userData.verticalCode);
    }
    return UserInfoEntity(
        empCode: userData.sub,
        name: userData.name,
        designationCode: userData.designationCode,
        branchCode: userData.branchCode,
        emailId: userData.email,
        mobileNo: userData.mobileNo,
        userRole: userRole,
        userType: userType);
  }

  UserType _getUserType(String typeOfUser) {
    var userType = UserType.values
        .firstWhere((element) => element.name == typeOfUser.toLowerCase());
    return userType;
  }
}
