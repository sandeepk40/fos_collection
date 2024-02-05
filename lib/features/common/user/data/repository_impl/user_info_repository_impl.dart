import "package:database/collection/user/tables/user_info_data.dart";
import "package:database/collection/user/user_info_data_db_source_impl.dart";
import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/user_info_entity.dart";
import "../../domain/repository/user_info_repository.dart";
import "../../domain/user_info_enum_extensions.dart";
import "../datasource/remote/user_info_api.dart";
import "../models/user_info_response_model.dart";

class UserInfoRepositoryImpl extends UserInfoRepository {
  final NetworkConnectivityInfo? networkInfo;
  late UserInfoApi _userInfoApi;
  late UserInfoDataDBSource _userInfoDataDBSource;

  UserInfoRepositoryImpl({
    this.networkInfo,
    UserInfoDataDBSource? userInfoDataDBSource,
    UserInfoApi? userInfoApi,
  }) {
    _userInfoDataDBSource = userInfoDataDBSource ??
        UserInfoDataDBSourceImpl(buildNumber: databaseSchemaVersion);
    _userInfoApi = userInfoApi ?? UserInfoApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<UserInfoEntity>> fetchUserInfoData() async {
    try {
      UserInfoResponseModel response =
          await _userInfoApi.fetchLandingCollectionsData();
      switch (checkResponseStatus(response.status!)) {
        case APIStatus.success:
          final userInfoDB = _mappingDataIntoUserInfoData(response.data);
          final userOfflineData =
              await _userInfoDataDBSource.storeUserInfoData(userInfoDB);
          if (!userOfflineData!) {
            return Result.apiFailure(kUserDataStorageFailure);
          }
          final userEntity = await getUserInfo();
          return Result.success(userEntity);
        case APIStatus.failure:
          final userEntity = await getUserInfo();
          return Result.success(userEntity);
          /// TODO- Skipped failure case until QA server is available.
          /// uncomment & replace with below once available
          //return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<UserInfoEntity> getUserInfo() async {
    UserInfoData? userInfo = _userInfoDataDBSource.getUserInfoData();
    if (userInfo != null) {
      return _fetchUserInfo(userInfo);
    }
    return UserInfoEntity();
  }

  UserInfoData _mappingDataIntoUserInfoData(
      UserInfoResponseData? responseData) {
    UserType userType =
        _getUserType(responseData?.userData?.verticalCode ?? "BLM");
    String userRole = userType.userStatus.name;
    String verticalCode = responseData?.userData?.verticalCode?.toLowerCase() ?? UserType.blm.name;

    return UserInfoData(
      responseData?.userData?.empCode ?? "",
      responseData?.userData?.name ?? "",
      responseData?.userData?.designationCode ?? "",
      responseData?.userData?.branchCode ?? "",
      responseData?.userData?.mailId ?? "",
      responseData?.userData?.mobileNo ?? "",
      responseData?.userData?.reportingTo ?? "",
      userRole,
      verticalCode,
    );
  }

  UserInfoEntity _fetchUserInfo(UserInfoData userData) {
    UserRole? userRole;
    UserType? userType;
    if(UserRole.values.any((element) => element.name == userData.userRole)){
      userRole = UserRole.values
          .firstWhere((element) => element.name == userData.userRole);
    }
    if(UserType.values.any((element) => element.name == userData.verticalCode)){
      userType = UserType.values
          .firstWhere((element) => element.name == userData.verticalCode);
    }
    return UserInfoEntity(
        empCode: userData.empCode,
        name: userData.name,
        designationCode: userData.designationCode,
        branchCode: userData.branchCode,
        emailId: userData.emailId,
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
