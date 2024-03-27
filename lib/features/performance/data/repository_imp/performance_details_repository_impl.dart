import "package:dls/widgets/sticky_table/header_row.dart";
import "package:dls/widgets/sticky_table/sticky_column.dart";
import "package:dls/widgets/sticky_table/sticky_row.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../collection_dashboard/domain/mapper/mapper_performance_metric_entity.dart";
import "../../../common/master_config.dart";
import "../../../common/master_config.dart";
import "../../../common/user/data/models/user_info_response_model.dart";
import "../../../common/user/domain/entities/user_info_entity.dart";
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
  Future<Result<PerformanceTableEntity?>> getReporteesPerformanceDetails(
      PerformanceDetailsRequestModel performanceDetailsRequestModel,
      String userId,
      UserType userType,
      UserRole userRole) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      /* PerformanceDetailsResponseModel responseModel =
          await _performanceDetailsApi.getReporteesPerformanceDetails();*/

      /*switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          List<PerformanceMetrics> list = responseModel.data ?? [];
          List<DashboardDataEntity> performanceEntity =
              MasterConfig.dataConfig.dashboardDataEntities;
          List<HeaderRow> headerRows =
              createHeaderRowsFromDashboardDataEntity(performanceEntity);
          Map<Reportee, Map<String, dynamic>> performanceMetricsMap = {};
          for (var item in list) {
            performanceMetricsMap[Reportee(
                    sapCode: item.sapCode, userName: item.reporteeName)] =
                performanceEntityValues(item, performanceEntity);
          }
          return Result.success(PerformanceTableEntity(
              performanceMatrix:
                  transform(performanceMetricsMap, performanceEntity),
              headerRows: headerRows));
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }*/
      List<DashboardDataEntity> dashboardDataEntity = MasterConfig
          .dataConfig.dashboardDataEntities
          .where((element) =>
              element.screenType == ScreenType.dashboard &&
              element.usertype == userType)
          .toList();
      List<HeaderRow> headerRows =
          createHeaderRowsFromDashboardDataEntity(dashboardDataEntity);
      return Result.success(PerformanceTableEntity(
          performanceMatrix: transform({}, dashboardDataEntity),
          headerRows: headerRows));
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<HeaderRow> createHeaderRowsFromDashboardDataEntity(
      List<DashboardDataEntity> dashboardDataEntities) {
    List<HeaderRow> headerRows = [];
    // List of user type names
    /* List<String> allowedUserTypeNames = [
      'bau',
      'bcv',
      'bfe',
      'blm',
      'bre',
      'bso',
      'csb',
      'chb',
      'cnp',
      'cbd',
      'bdm',
      'bpl',
      'b2w'
    ];*/

    for (var dashboardDataEntity in dashboardDataEntities) {
      // Check if the user type name is in the allowed list
      //if (allowedUserTypeNames.contains(dashboardDataEntity.usertype.name)) {
      dashboardDataEntity.values.forEach((valueEntity) {
        HeaderRow headerRow = HeaderRow(
          order: dashboardDataEntity.usertype.index,
          title: valueEntity.value ?? "",
          formatType: _getHeaderFormatType(valueEntity.format),
        );
        headerRows.add(headerRow);
      });
      //}
    }

    return headerRows;
  }

// Helper function to convert DashboardItemFormat to HeaderFormatType
  HeaderFormatType _getHeaderFormatType(DashboardItemFormat format) {
    switch (format.name) {
      case "numeric":
        return HeaderFormatType.numeric;
      case "yesOrNo":
        return HeaderFormatType.yesOrNo;
      case "percent":
        return HeaderFormatType.percent;
      case "amount":
        return HeaderFormatType.amount;
      case "checkBox":
        return HeaderFormatType.checkBox;
      case "distance":
        return HeaderFormatType.distance;
      default:
        return HeaderFormatType.none;
    }
  }
}

Map<String, dynamic> performanceEntityValues(
    PerformanceMetrics item, List<DashboardDataEntity> performanceEntity) {
  Map<String, dynamic> performanceValues = {};
  Map itemMap = item.toJson();
  for (var element in performanceEntity) {
    performanceValues[element.item.name] = itemMap[element.item.name];
  }
  return performanceValues;
}

Map<StickyColumn, List<StickyRow>> transform(
    Map<Reportee, Map<String, dynamic>> performanceMetricsMap,
    List<DashboardDataEntity> performanceEntity) {
  return performanceMetricsMap.map((key, metrics) => MapEntry(
      StickyColumn(title: key.userName ?? ""),
      _getStickyRow(metrics, performanceEntity)));
}

List<StickyRow<dynamic>> _getStickyRow(
    Map<String, dynamic> metrics, List<DashboardDataEntity> performanceEntity) {
  return metrics.entries
      .map((e) => StickyRow(
          order: performanceEntity
              .indexWhere((element) => element.item.name == e.key),
          value: e.value))
      .toList();
}
