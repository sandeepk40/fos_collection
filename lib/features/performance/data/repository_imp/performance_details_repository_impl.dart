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
      UserRole userRole,
      UserAccessType userAccessType) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
       PerformanceDetailsResponseModel responseModel = await _performanceDetailsApi.getReporteesPerformanceDetails();

      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          List<PerformanceMetrics> list = responseModel.data?.reporteesPerformanceMatrix ?? [];
          int totalNoOfContracts = responseModel.data?.totalContactCount ?? 0;
          List<DashboardDataEntity> dashboardDataEntity = MasterConfig
              .dataConfig.dashboardDataEntities
              .where((element) =>
              element.screenType == ScreenType.dashboard &&
              element.usertype == userType &&
              element.item == DashboardItem.performance &&
              element.userMode == userAccessType)
              .toList();
          List<HeaderRow> headerRows =
          createHeaderRowsFromDashboardDataEntity(dashboardDataEntity);
          Map<Reportee, Map<String, dynamic>> performanceMetricsMap = {};
          for (var item in list) {
            performanceMetricsMap[Reportee(
                    sapCode: item.sapCode, userName: item.reporteeName)] =
                performanceEntityValues(item, dashboardDataEntity);
          }
          return Result.success(PerformanceTableEntity(
              performanceMatrix:
                  transform(performanceMetricsMap, totalNoOfContracts, dashboardDataEntity),
              headerRows: headerRows));
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
      /*List<DashboardDataEntity> dashboardDataEntity = MasterConfig
          .dataConfig.dashboardDataEntities
          .where((element) =>
              element.screenType == ScreenType.dashboard &&
              element.usertype == userType &&
              element.item == DashboardItem.performance &&
              element.userMode == userAccessType)
          .toList();
      List<HeaderRow> headerRows =
          createHeaderRowsFromDashboardDataEntity(dashboardDataEntity);
      return Result.success(PerformanceTableEntity(
          performanceMatrix: transform({}, 40, dashboardDataEntity),
          headerRows: headerRows));*/
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<HeaderRow> createHeaderRowsFromDashboardDataEntity(
      List<DashboardDataEntity> dashboardDataEntities) {
    List<HeaderRow> headerRows = [];
    for (var dashboardDataEntity in dashboardDataEntities) {
      dashboardDataEntity.values.forEach((valueEntity) {
        HeaderRow headerRow = HeaderRow(
          order: dashboardDataEntity.usertype.index,
          title: valueEntity.value ?? "",
          formatType: _getHeaderFormatType(valueEntity.format),
        );
        headerRows.add(headerRow);
      });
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
      case "percentage":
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
    int? totalNoOfContracts,
    List<DashboardDataEntity> dashboardDataEntity) {
  Map<StickyColumn, List<StickyRow>> metricsMap = performanceMetricsMap.map(
      (key, metrics) => MapEntry(
          StickyColumn(title: _formatTitle(key.userName, metrics)),
          _getStickyRows(metrics, dashboardDataEntity)));
  return _appendFooter(metricsMap, performanceMetricsMap, totalNoOfContracts,
      dashboardDataEntity);
}

Map<StickyColumn, List<StickyRow>> _appendFooter(
    Map<StickyColumn, List<StickyRow>> metricsMap,
    Map<Reportee, Map<String, dynamic>> performanceMetricsMap,
    int? totalNoOfContracts,
    List<DashboardDataEntity> dashboardDataEntity) {
  final footerMap = {
    StickyColumn(title: "Total($totalNoOfContracts)"): _getFooterStickyRows(
        metricsMap, performanceMetricsMap, dashboardDataEntity)
  };
  metricsMap.addEntries(footerMap.entries);
  return metricsMap;
}

List<StickyRow<dynamic>> _getFooterStickyRows(
    Map<StickyColumn, List<StickyRow>> metricsMap,
    Map<Reportee, Map<String, dynamic>> performanceMetricsMap,
    List<DashboardDataEntity> dashboardDataEntities) {
  List<String> headerKeys = [];
  for (var dashboradEntity in dashboardDataEntities) {
    dashboradEntity.values.map((e) {
      headerKeys.add(e.key!);
    });
  }

  List<DashboardItemFormat> fieldFormats = [];
  for (var dashboradEntity in dashboardDataEntities) {
    dashboradEntity.values.map((e) {
      fieldFormats.add(e.format);
    });
  }

  List<StickyRow<dynamic>> stickyRows = [];
  for (int index = 0; index < headerKeys.length; index++) {
    double value = 0.0;
    for (var metric in performanceMetricsMap.values) {
      if (metric.keys.contains(headerKeys[index])) {
        double attributeValue = metric[headerKeys[index]];
        value += attributeValue;
      }
    }
    double formattedValue = 0;
    switch (fieldFormats[index]) {
      case DashboardItemFormat.amount:
        formattedValue = value;
        break;
      case DashboardItemFormat.percentage:
        formattedValue = value / performanceMetricsMap.keys.length;
        break;
      case DashboardItemFormat.none:
        formattedValue = value;
        break;
    }
    stickyRows.add(StickyRow(order: index, value: formattedValue));
  }

  return stickyRows;
}

String _formatTitle(String? userName, Map<String, dynamic> metrics) {
  return "$userName(${metrics['contractCount']})";
}

List<StickyRow<dynamic>> _getStickyRows(
    Map<String, dynamic> metrics, List<DashboardDataEntity> performanceEntity) {
  return metrics.entries
      .map((e) => StickyRow(
          order: performanceEntity
              .firstWhere((element) => element.item.name == e.key)
              .usertype
              .index,
          value: e.value))
      .toList();
}
