import "package:network/utils/connectivity_info.dart";

import "../../../../network/network_service.dart";
import "../../../account_details/data/datasource/remote/account_details_api.dart";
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
      LandingCollectionsApi? landingCollectionsApi,
      AccountDetailsApi? accountDetailsApi}) {
    _landingCollectionsApi = landingCollectionsApi ??
        LandingCollectionsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<LandingCollectionsEntity>> fetchLandingCollectionsData() async {
    if (await networkInfo.isConnected() == false) {
      //TODO: Offline API need to Add
      //return Result.failure(ErrorResponse("", [noInternetConnection]));
      return Result.success(landingCollectionsOfflineEntity());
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
        isOffline: true,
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

  LandingCollectionsEntity landingCollectionsOfflineEntity() {
    return LandingCollectionsEntity(
        isOffline: false,
        roleCount: 2,
        userDataEntity: LandingCollectionsUserDataEntity(
            empCode: "24004088",
            name: "Rohit Agarwalla",
            designationCode: "L4DH",
            branchCode: "HO",
            mailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
            mobileNo: "9678006780",
            reportingTo: "27008118",
            verticalCode: ""),
        directReportsDataEntity: [],
        rolesDataDataEntity: []);
  }
}
