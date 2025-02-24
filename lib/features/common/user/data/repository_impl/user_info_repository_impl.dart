import "package:database/user/user_account_database_connector.dart";
import "package:database/user/user_account_database_connector_impl.dart";
import "package:database/user/user_profile_db.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/assets/constants.dart";
import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";
import "package:realm/realm.dart";
import "package:storage/storage.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/user_info_entity.dart";
import "../../domain/repository/user_info_repository.dart";
import "../../domain/user_info_enum_extensions.dart";
import "../datasource/remote/user_info_api.dart";
import "../models/user_info_response_model.dart";
import "package:storage/storage_manager.dart";

class UserInfoRepositoryImpl extends UserInfoRepository {
  late Storage _secureStorage;
  late NetworkConnectivityInfo? networkInfo;
  late UserInfoApi _userInfoApi;
  late UserAccountDatabaseConnector _userAccountDatabaseConnector;

  UserInfoRepositoryImpl({
    NetworkConnectivityInfo? networkInfo,
    UserAccountDatabaseConnector? userAccountDatabaseConnector,
    UserInfoApi? userInfoApi,
    Storage? storage,
  }) {
    this.networkInfo = networkInfo ?? NetworkConnectivityInfo();
    _userAccountDatabaseConnector = userAccountDatabaseConnector ??
        UserAccountDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);
    _userInfoApi = userInfoApi ?? UserInfoApi(CollectionNetworkClient().dio);
    _secureStorage = storage ?? Storage.secureManager;
  }

  Future<bool> _setUserVerticalCodeInSecureStorage(
      {required String verticalCode}) async {
    try {
      await _secureStorage.setItem(
          key: USER_VERTICAL_CODE, value: verticalCode);
      return true;
    } on Exception catch (_) {
      return false;
    }
  }

  String getUserVerticalCode(
      {required String verticalCode, required String operationCatergory}) {
    if (verticalCode.isNotEmpty && verticalCode != "NA") {
      return verticalCode.toLowerCase();
    }

    return operationCatergory.toLowerCase() == UserType.cas.name
        ? UserType.cas.name
        : UserType.unavailable.name;
  }

  @override
  Future<Result<UserInfoEntity>> fetchUserInfoData() async {
    if (await networkInfo?.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", []));
    }
    try {
      UserInfoResponseModel response =
          await _userInfoApi.fetchLandingCollectionsData();
      switch (checkResponseStatus(response.status!)) {
        case APIStatus.success:
          UserData? userData = response.data?.userData;
          List<Reportee> reporteesList = response.data?.reporteesList ?? [];
          String verticalCode = getUserVerticalCode(
              verticalCode: userData?.verticalCode ?? "",
              operationCatergory: userData?.operationCategory ?? "");

          UserType userType = _getUserType(verticalCode);
          String userRole = userType.userStatus.name;

          await _setUserVerticalCodeInSecureStorage(
              verticalCode: userType.name.toLowerCase());
          String userAccessType = response.data?.reporteesList?.isEmpty ?? true
              ? UserAccessType.fieldExecutive.name
              : UserAccessType.abmOrACM.name;
          // await _setUserVerticalCodeInSecureStorage(verticalCode: verticalCode);
          final userProfileData =
              await _userAccountDatabaseConnector.updateUserProfileData(
                  sub: userData?.empCode ?? "",
                  verticalCode: userType.name.toLowerCase(),
                  userRole: userRole,
                  isConsentRequired: userData?.isConsentRequired ?? true,
                  mobileNo: userData?.mobileNo ?? "",
                  designationCode: userData?.designationCode ?? "",
                  operationCategory: userData?.operationCategory ?? "",
                  branchCode: userData?.branchCode ?? "",
                  reportingTo: userData?.reportingTo ?? "",
                  active: userData?.active ?? "A",
                  endDate: userData?.endDate ?? "",
                  userAccessType: userAccessType,
                  reporteesList: modelMapToDB(reporteesList));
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

  List<ReporteeModel> modelMapToDB(List<Reportee> reporteesList) {
    return reporteesList
        .map((e) =>
            ReporteeModel(ObjectId(), sapCode: e.sapCode, userName: e.userName))
        .toList();
  }

  @override
  Future<UserInfoEntity> getUserInfo() async {
    try {
      UserProfileDB userInfo = _userAccountDatabaseConnector.queryUserInfo();
      String verticalCode =
          userInfo.verticalCode?.toLowerCase() ?? UserType.blm.name;
      await _setUserVerticalCodeInSecureStorage(verticalCode: verticalCode);
      return _fetchUserInfo(userInfo);
    } catch (e) {
      return UserInfoEntity();
    }
  }

  UserInfoEntity _fetchUserInfo(UserProfileDB userData) {
    UserRole? userRole;
    UserType? userType;
    UserAccessType? userAccessType;
    if (UserRole.values.any((element) => element.name == userData.userRole)) {
      userRole = UserRole.values
          .firstWhere((element) => element.name == userData.userRole);
    }
    if (UserType.values
        .any((element) => element.name == userData.verticalCode)) {
      userType = UserType.values
          .firstWhere((element) => element.name == userData.verticalCode);
    }
    if (UserAccessType.values
        .any((element) => element.name == userData.userAccessType)) {
      userAccessType = UserAccessType.values
          .firstWhere((element) => element.name == userData.userAccessType);
    }
    return UserInfoEntity(
        empCode: userData.sub,
        name: userData.name,
        designationCode: userData.designationCode,
        branchCode: userData.branchCode,
        emailId: userData.email,
        mobileNo: userData.mobileNo,
        userRole: userRole,
        operationCategory: userData.operationCategory,
        verticalCode: userData.verticalCode,
        isConsentRequired: userData.isConsentRequired,
        userType: userType,
        userAccessType: userAccessType,
        active: userData.active,
        endDate: userData.endDate,
        reporteesList: dbMapToModel(userData.reporteesList));
  }

  UserType _getUserType(String typeOfUser) {
    var userType = UserType.values
        .firstWhere((element) => element.name == typeOfUser.toLowerCase());
    return userType;
  }

  List<Reportee> dbMapToModel(List<ReporteeModel> dbModels) {
    return dbModels
        .map((e) => Reportee(sapCode: e.sapCode, userName: e.userName))
        .toList();
  }
}
