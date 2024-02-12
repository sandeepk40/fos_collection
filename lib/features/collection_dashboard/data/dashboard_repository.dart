import "package:fos_collection/features/collection_dashboard/data/datasource/remote/landing_page_api.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../core/constants/app_strings.dart";
import "../../../core/utils/network_helper.dart";
import "../../../network/network_service.dart";
import "../../common/user/domain/entities/user_info_entity.dart";
import "../domain/entities/home_screen_entity.dart";
import "../domain/mapper/mapper_home_screen_entity.dart";
import "../domain/repository/dashboard_repository.dart";
import "models/remote/landing_page_response_model.dart";

class DashboardRepositoryImpl extends DashboardRepository {
  late final LandingPageApi _landingPageApi;
  late final MapperHomeScreenEntity _mapperHomeScreenEntity;
  final NetworkConnectivityInfo networkInfo;

  DashboardRepositoryImpl(
      {required this.networkInfo,
      LandingPageApi? landingPageApi,
      MapperHomeScreenEntity? mapperHomeScreenEntity}) {
    _landingPageApi = landingPageApi ??
        LandingPageApi(
          //DioHelper.getDioClientMockoon(),
          CollectionNetworkClient().dio,
        );
    _mapperHomeScreenEntity =
        mapperHomeScreenEntity ?? MapperHomeScreenEntity();
  }

  @override
  Future<Result<HomeScreenEntity>> fetchDashboardDetails(
      UserType userType) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      LandingPageResponseModel response =
          await _landingPageApi.fetchLandingPageDetails();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          if (response.data != null) {
            final homeScreenEntity =
                _mapperHomeScreenEntity.transform(response.data!, userType);
            return Result.success(homeScreenEntity);
          } else {
            return Result.apiFailure("No Data");
          }
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
