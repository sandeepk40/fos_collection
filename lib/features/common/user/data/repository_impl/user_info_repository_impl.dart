import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/user_info_entity.dart";
import "../../domain/repository/user_info_repository.dart";
import "../datasource/remote/user_info_api.dart";
import "../models/user_info_response_model.dart";

class UserInfoRepositoryImpl extends UserInfoRepository {
  final NetworkConnectivityInfo networkInfo;
  late UserInfoApi _userInfoApi;

  UserInfoRepositoryImpl(
      {required this.networkInfo, UserInfoApi? userInfoApi}) {
    _userInfoApi = userInfoApi ?? UserInfoApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<UserInfoEntity>> fetchUserInfoData() async {
    if (await networkInfo.isConnected() == false) {
      //TODO: Offline API need to Add
      //return Result.failure(ErrorResponse("", [noInternetConnection]));
      return Result.success(userInfoOfflineEntity());
    }
    try {
      UserInfoResponseModel response =
          await _userInfoApi.fetchLandingCollectionsData();
      switch (checkResponseStatus(response.status!)) {
        case APIStatus.success:
          return Result.success(userInfoEntity(response.data));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  UserInfoEntity userInfoEntity(UserInfoResponseData? responseData) {
    return UserInfoEntity(
        isOffline: true,
        roleCount: 2,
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

  UserInfoEntity userInfoOfflineEntity() {
    return UserInfoEntity(
        isOffline: false,
        roleCount: 2,
        userDataEntity: UserDataEntity(
            empCode: "24004088",
            name: "Rohit Agarwalla",
            designationCode: "L4DH",
            branchCode: "HO",
            mailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
            mobileNo: "9678006780"),
        directReportsDataEntity: [],
        rolesDataDataEntity: []);
  }
}
