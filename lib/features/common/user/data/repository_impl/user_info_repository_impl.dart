import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/extensions/enum_extensions.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/user_info_entity.dart";
import "../../domain/repository/user_info_repository.dart";
import "../datasource/remote/user_info_api.dart";
import "../models/user_info_data.dart";
import "../models/user_info_response_model.dart";
import "user_info_data_db_source_impl.dart";

class UserInfoRepositoryImpl extends UserInfoRepository {
  final NetworkConnectivityInfo? networkInfo;
  late UserInfoApi _userInfoApi;
  late UserInfoDataDBSource? userInfoDataDBSource;

  UserInfoRepositoryImpl(
      {this.networkInfo, this.userInfoDataDBSource, UserInfoApi? userInfoApi}) {
    _userInfoApi = userInfoApi ?? UserInfoApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<UserInfoEntity>> fetchUserInfoData() async {
    try {
      UserInfoResponseModel response =
          await _userInfoApi.fetchLandingCollectionsData();
      switch (checkResponseStatus(response.status!)) {
        case APIStatus.success:
          final userInfoDB = userInfoDataDB(response.data);
          final userOfflineData =
              await userInfoDataDBSource?.storeUserInfoData(userInfoDB);
          if (!userOfflineData!) {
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
    UserInfoData? userInfo = userInfoDataDBSource?.getUserInfoData();
    if(userInfo != null){
      return fetchUserInfo(userInfo);
    }
    return UserInfoEntity();
  }

  UserInfoData userInfoDataDB(UserInfoResponseData? responseData) {
    String userRole =
        CommonUtils.getUserType(responseData?.userData?.verticalCode ?? "")
            .userStatus
            .name;
    return UserInfoData(
        responseData?.userData?.empCode ?? "",
        responseData?.userData?.name ?? "",
        responseData?.userData?.designationCode ?? "",
        responseData?.userData?.branchCode ?? "",
        responseData?.userData?.mailId ?? "",
        responseData?.userData?.mobileNo ?? "",
        responseData?.userData?.reportingTo ?? "",
        userRole);
  }

  UserInfoEntity fetchUserInfo(UserInfoData userData) {
    return UserInfoEntity(
        empCode: userData.empCode,
        name: userData.name,
        designationCode: userData.designationCode,
        branchCode: userData.branchCode,
        emailId: userData.emailId,
        mobileNo: userData.mobileNo,
        userRole: userData.userRole);
  }
}
