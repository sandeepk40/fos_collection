import "package:fos_collection/features/common/user/data/repository_impl/user_info_data_db_source_impl.dart";
import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/user_info_entity.dart";
import "../../domain/repository/user_info_repository.dart";
import "../datasource/remote/user_info_api.dart";
import "../models/user_info_data_db.dart";
import "../models/user_info_response_model.dart";

class UserInfoRepositoryImpl extends UserInfoRepository {
  final NetworkConnectivityInfo networkInfo;
  late UserInfoApi _userInfoApi;
  late UserInfoDataDBSource? userInfoDataDBSource;

  UserInfoRepositoryImpl(
      {required this.networkInfo,
      this.userInfoDataDBSource,
      UserInfoApi? userInfoApi}) {
    _userInfoApi = userInfoApi ?? UserInfoApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<UserInfoEntity>> fetchUserInfoData() async {
    if (await networkInfo.isConnected() == false) {
      return Result.success(fetchUserInfoDataOffline());
    }
    try {
      UserInfoResponseModel response =
          await _userInfoApi.fetchLandingCollectionsData();
      switch (checkResponseStatus(response.status!)) {
        case APIStatus.success:
          final userInfoDB = userInfoDataDB(response.data);
          final userOfflineData =
              userInfoDataDBSource?.storeUserInfoData(userInfoDB);
          if (!userOfflineData!) {
            return Result.apiFailure("UserDataStorageFailure");
          }
          return Result.success(fetchUserInfoDataOnline(response.data));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  UserInfoDataDB userInfoDataDB(UserInfoResponseData? responseData) {
    return UserInfoDataDB(
        responseData?.userData?.empCode ?? "",
        responseData?.userData?.name ?? "",
        responseData?.userData?.designationCode ?? "",
        responseData?.userData?.branchCode ?? "",
        responseData?.userData?.mailId ?? "",
        responseData?.userData?.mobileNo ?? "",
        responseData?.userData?.reportingTo ?? "",
        responseData?.userData?.verticalCode ?? "");
  }

  UserInfoEntity fetchUserInfoDataOffline() {
    UserInfoDataDB? userData = userInfoDataDBSource?.getAUserInfoDataDB();
    return UserInfoEntity(
      isOffline: true,
      userDataEntity: UserDataEntity(
          empCode: userData?.empCode,
          name: userData?.name,
          designationCode: userData?.designationCode,
          branchCode: userData?.branchCode,
          mailId: userData?.mailId,
          mobileNo: userData?.mobileNo,
          verticalCode: userData?.verticalCode),
    );
  }

  UserInfoEntity fetchUserInfoDataOnline(UserInfoResponseData? responseData) {
    return UserInfoEntity(
        isOffline: true,
        userDataEntity: UserDataEntity(
            empCode: responseData?.userData?.empCode,
            name: responseData?.userData?.name,
            designationCode: responseData?.userData?.designationCode,
            branchCode: responseData?.userData?.branchCode,
            mailId: responseData?.userData?.mailId,
            mobileNo: responseData?.userData?.mobileNo,
            verticalCode: responseData?.userData?.verticalCode),
        directReportsDataEntity: responseData?.directReportsData,
        rolesDataDataEntity: responseData?.rolesData);
  }
}
