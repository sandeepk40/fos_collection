import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_strings.dart";
import "../../../../network/network_service.dart";
import "../../domain/entities/landing_collections_entity.dart";
import "package:network/repository/models/result.dart";
import "../../domain/repository/landing_collections_repository.dart";
import "../datasource/remote/landing_collections_api.dart";
import "../models/landing_collections_response_model.dart";

class LandingCollectionsRepositoryImpl extends LandingCollectionRepository {
  final NetworkConnectivityInfo networkInfo;
  late LandingCollectionsApi _landingCollectionsApi;

  LandingCollectionsRepositoryImpl(
      {required this.networkInfo,
      LandingCollectionsApi? landingCollectionsApi}) {
    _landingCollectionsApi = landingCollectionsApi ??
    LandingCollectionsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<LandingCollectionsEntity>> fetchLandingCollectionsData() async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      LandingCollectionsResponseModel response =
          await _landingCollectionsApi.fetchLandingCollectionsData();
      switch (checkResponseStatus(response.status!)) {
        case APIStatus.success:
          return Result.success(landingCollectionsEntity(response.data));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  LandingCollectionsEntity landingCollectionsEntity(
      LandingCollectionsResponseData? responseData) {
    return LandingCollectionsEntity(
        title: "One Mahindra",
        roleCount: 2,
        userDataEntity: LandingCollectionsUserDataEntity(
            empCode: responseData?.userData?.empCode,
            name: responseData?.userData?.name,
            designationCode: responseData?.userData?.designationCode,
            branchCode: responseData?.userData?.branchCode,
            mailId: responseData?.userData?.mailId,
            mobileNo: responseData?.userData?.mobileNo,
            reportingTo: responseData?.userData?.reportingTo,
            verticalCode: responseData?.userData?.verticalCode),
        directReportsDataEntity: responseData?.directReportsData,
        rolesDataDataEntity: responseData?.rolesData);
  }
}
