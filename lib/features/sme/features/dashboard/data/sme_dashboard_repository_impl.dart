import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../network/network_service.dart";
import "../domain/entities/sme_home_screen_entity.dart";
import "../domain/mapper/mapper_sme_home_screen_entity.dart";
import "../domain/repository/sme_dashboard_repository.dart";
import "datasource/sme_landing_page_api.dart";
import "models/remote/sme_landing_page_response_model.dart";

class SmeDashboardRepositoryImpl extends SmeDashboardRepository {
  late final SmeLandingPageApi _smeLandingPageApi;
  late final MapperSmeHomeScreenEntity _mapperSmeHomeScreenEntity;
  final NetworkConnectivityInfo networkInfo;

  SmeDashboardRepositoryImpl({
    required this.networkInfo,
    SmeLandingPageApi? smeLandingPageApi,
    MapperSmeHomeScreenEntity? mapperSmeHomeScreenEntity,
  }) {
    _smeLandingPageApi = smeLandingPageApi ??
        SmeLandingPageApi(
          CollectionNetworkClient().dio,
        );
    _mapperSmeHomeScreenEntity =
        mapperSmeHomeScreenEntity ?? MapperSmeHomeScreenEntity();
  }

  @override
  Future<Result<SmeHomeScreenEntity>> fetchSmeDashboardDetails(
      {String? sapCode}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", ["No Network found"]));
    }
    try {
      SmeLandingPageResponseModel response =
          await _smeLandingPageApi.fetchLandingPageDetails(sapCode: sapCode);

      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          if (response.data != null) {
            final smeHomeScreenEntity = _mapperSmeHomeScreenEntity.transform(
              collectionDashboard: response.data ?? SmeDashboard(),
            );

            return Result.success(smeHomeScreenEntity);
          } else {
            return Result.apiFailure(SmeLandingPageResponseModel(
                status: "failure", errorCode: "Something went wrong!"));
          }
        case APIStatus.failure:
          return Result.apiFailure(response.data);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
