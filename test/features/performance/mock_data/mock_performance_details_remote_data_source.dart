import "dart:convert";

import "package:fos_collection/features/performance/data/datasource/remote/performance_details_api.dart";
import "package:fos_collection/features/performance/data/model/performance_details_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

final performanceDetailsAPIResponse = json.decode(
    '''{"status":"success","data": {"reporteePerformanceData": [{ "sapCode": "100005631", "reporteeName": "Sunil K","contractCount": 2,"collectionEfficiencyPercent": 23, "cdEfficiencyPercent": 25,"fwdFlowPercent": 67, "is30Plus6Mob": 7,"pnpaCount": 2,"nilOdPercent": 22,"earlyDeliqPercent": 45, "cdDueCount": 22, "ageing0PerfPercent": 38,"npaResolutionPercent": 23, "bdBook": 2, "amountCollected": 20000, "incentive": 1000,"ageing1FFPercent": 23, "ageing2FFPercent": 33,"ageing3FFPercent": 52}],"totalContactCount": 4}}''');
final performanceDetailsNoDataResponse =
    json.decode('''{"status":"success","data": null}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

class MockPerformanceDetailsSuccessApi extends Mock implements PerformanceDetailsApi {
  @override
  Future<PerformanceDetailsResponseModel> getReporteesPerformanceDetails() async{
    final value = PerformanceDetailsResponseModel.fromJson(performanceDetailsAPIResponse);
    return Future.value(value);
  }
}

class MockPerformanceDetailsAPINoResponse extends Mock implements PerformanceDetailsApi {
  @override
  Future<PerformanceDetailsResponseModel> getReporteesPerformanceDetails() async{
    final value = PerformanceDetailsResponseModel.fromJson(performanceDetailsNoDataResponse);
    return Future.value(value);
  }
}

class MockPerformanceDetailsFailureApi extends Mock implements PerformanceDetailsApi {
  @override
  Future<PerformanceDetailsResponseModel> getReporteesPerformanceDetails() async{
    final value = PerformanceDetailsResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}
