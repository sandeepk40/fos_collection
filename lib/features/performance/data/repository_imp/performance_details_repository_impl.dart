import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../collection_dashboard/domain/mapper/mapper_performance_metric_entity.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../domain/entities/performance_entity.dart";
import "../../domain/entities/performance_table_entity.dart";
import "../../domain/repositories/performance_details_repository.dart";
import "../datasource/remote/performance_details_api.dart";
import "../model/performance_details_entity_mapper.dart";
import "../model/performance_details_request_model.dart";
import "../model/performance_details_response_model.dart";

class PerformanceDetailsRepositoryImpl extends PerformanceDetailsRepository {
  final NetworkConnectivityInfo networkInfo;
  late final PerformanceDetailsApi _performanceDetailsApi;

  PerformanceDetailsRepositoryImpl({
    required this.networkInfo,
    PerformanceDetailsApi? performanceDetailsApi,
  }) {
    _performanceDetailsApi = performanceDetailsApi ??
        PerformanceDetailsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<PerformanceTableEntity?>> getReporteesPerformanceDetails(PerformanceDetailsRequestModel performanceDetailsRequestModel, String userId, UserType? userType, UserRole? userRole)
  async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      Map<String, dynamic> jsonRequest =
          performanceDetailsRequestModel.toJson();
      PerformanceDetailsResponseModel responseModel =
          await _performanceDetailsApi.getReporteesPerformanceDetails(
              requestValues: jsonRequest
                ..removeWhere(
                  (key, value) => value == null,
                ),
              userId: userId);

      /*switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(
              PerformanceTableEntity(
                 performanceMetrics : MapperPerformanceMetricEntity().filterBasedOnUserType(items: MapperPerformanceMetricEntity().transform(items: ), userType: userType, configData: configData),
                 performanceEntities: PerformanceDetailsEntityMapper.performanceEntityList(responseModel))
              );
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }*/
     return Result.success(PerformanceTableEntity(headerRows: [], performanceMetrics: []));

    } catch (e) {
      return Result.apiFailure(e);
    }
  }

}
