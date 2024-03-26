import "package:dls/widgets/sticky_table/header_row.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../collection_dashboard/domain/mapper/mapper_performance_metric_entity.dart";
import "../../../common/master_config.dart";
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
  Future<Result<PerformanceTableEntity?>> getReporteesPerformanceDetails(
      PerformanceDetailsRequestModel performanceDetailsRequestModel,
      String userId,
      UserType? userType,
      UserRole? userRole
      )
  async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      // Map<String, dynamic> jsonRequest =
      //     performanceDetailsRequestModel.toJson();
      // PerformanceDetailsResponseModel responseModel =
      //     await _performanceDetailsApi.getReporteesPerformanceDetails(
      //         requestValues: jsonRequest
      //           ..removeWhere(
      //             (key, value) => value == null,
      //           ),
      //         userId: userId);

      // switch (checkResponseStatus(responseModel.status.toLowerCase())) {
      //   case APIStatus.success:
      //     return Result.success(
      //         PerformanceTableEntity(
      //            performanceMetrics : MapperPerformanceMetricEntity().filterBasedOnUserType(
      //                items: MapperPerformanceMetricEntity().transform(items: ),
      //                userType: userType,
      //                configData: configData
      //            ),
      //            performanceEntities: PerformanceDetailsEntityMapper.performanceEntityList(responseModel))
      //         );
      //   case APIStatus.failure:
      //     return Result.failure(responseModel.errorResponse);
      // }

      List<DashboardDataEntity> dashboardDataEntity = MasterConfig.dataConfig.dashboardDataEntities;
      List<HeaderRow> headerRows = createHeaderRowsFromDashboardDataEntity(dashboardDataEntity);
      return Result.success(PerformanceTableEntity(headerRows: headerRows, performanceMetrics: []));

    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  List<HeaderRow> createHeaderRowsFromDashboardDataEntity(List<DashboardDataEntity> dashboardDataEntities) {
    List<HeaderRow> headerRows = [];
    // List of user type names
    List<String> allowedUserTypeNames = [
      'bau', 'bcv', 'bfe', 'blm', 'bre', 'bso', 'csb', 'chb', 'cnp', 'cbd', 'bdm', 'bpl', 'b2w'
    ];

    for(var dashboardDataEntity in dashboardDataEntities ){
      // Check if the user type name is in the allowed list
      if (allowedUserTypeNames.contains(dashboardDataEntity.usertype.name)) {
        dashboardDataEntity.values.forEach((valueEntity) {
          HeaderRow headerRow = HeaderRow(
            order: headerRows.length,
            title: valueEntity.key ?? "",
            formatType: _getHeaderFormatType(valueEntity.format),
          );
          headerRows.add(headerRow);
        });
      }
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



