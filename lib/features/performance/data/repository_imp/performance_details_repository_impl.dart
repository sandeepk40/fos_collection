import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../collection_dashboard/domain/entities/performance/performance_metric_entity.dart";
import "../../../collection_dashboard/domain/mapper/mapper_performance_metric_entity.dart";
import "../../../common/master_config.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
import "../../../my_calendar/domain/entities/reportee_entity.dart";
import "../../domain/entities/performance_table_entity.dart";
import "../../domain/repositories/performance_details_repository.dart";
import "../datasource/remote/performance_details_api.dart";
import "../model/performance_details_response_model.dart";

class PerformanceDetailsRepositoryImpl extends PerformanceDetailsRepository {
  final NetworkConnectivityInfo networkInfo;
  late final PerformanceDetailsApi _performanceDetailsApi;
  final MapperPerformanceMetricEntity mapperPerformanceMetricEntity;

  PerformanceDetailsRepositoryImpl({
    required this.networkInfo,
    PerformanceDetailsApi? performanceDetailsApi,
    MapperPerformanceMetricEntity? performanceMetricEntity,
  }) : mapperPerformanceMetricEntity =
            performanceMetricEntity ?? MapperPerformanceMetricEntity() {
    _performanceDetailsApi = performanceDetailsApi ??
        PerformanceDetailsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<PerformanceTableEntity?>> getReporteesPerformanceDetails(
      String userId,
      UserType userType,
      UserRole userRole,
      UserAccessType userAccessType) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      PerformanceDetailsResponseModel responseModel =
          await _performanceDetailsApi.getReporteesPerformanceDetails();

      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          final bodyData =
              responseModel.data?.reporteesPerformanceList?.map((reporteeData) {
            final ReporteeEntity reporteeEntity = ReporteeEntity(
                name: reporteeData["reporteeName"],
                sapCode: reporteeData["sapCode"],
                contractCount: reporteeData["contractCount"]);

            final performanceMetricList =
                mapperPerformanceMetricEntity.transform(
              items: reporteeData,
            );

            return MapEntry(reporteeEntity, performanceMetricList);
          });

          final reporteesMetricsData =
              Map<ReporteeEntity, List<PerformanceMetricEntity>>.fromEntries(
                  bodyData ?? []);

          int totalNoOfContracts = responseModel.data?.totalContactCount ?? 0;

          final masterConfigData =
              mapperPerformanceMetricEntity.getFilteredMasterConfigData(
                  userType: userType,
                  configData: MasterConfig.dataConfig.dashboardDataEntities,
                  userAccessType: userAccessType,
                  screenType: ScreenType.dashboard);

          return Result.success(PerformanceTableEntity(
              totalNoOfContracts: totalNoOfContracts,
              performanceMatrix: reporteesMetricsData.map(
                (key, values) => MapEntry(
                  key,
                  mapperPerformanceMetricEntity.filterBasedOnUserType(
                    items: values,
                    userType: userType,
                    screenType: ScreenType.dashboard,
                    configData: MasterConfig.dataConfig.dashboardDataEntities,
                    userAccessType: userAccessType,
                  ),
                ),
              ),
              headerRows: masterConfigData)
          );
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
