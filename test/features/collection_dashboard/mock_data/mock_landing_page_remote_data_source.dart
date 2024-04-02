import "dart:convert";

import "package:fos_collection/features/collection_dashboard/data/datasource/remote/landing_page_api.dart";
import "package:fos_collection/features/collection_dashboard/data/models/remote/landing_page_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

final landingPageAPIResponse = json.decode(
    '''{"status":"success","data":{"incentiveThisMonth":{"xoxodayIncentive":10000.0,"xoxodayUrl":"https://www.google.com/"},"performance":{"collectionEfficiency":35.0,"cdEfficiency":22,"forwardFlowCases":67.0,"is30Plus6MOB":3.0,"ageing1FFPercnet":23.0,"pnpaCount":2,"nilOdPercent":22.0,"cdDueCount":22,"ageing0PerfPercent":38.0,"earlyDelinquency":45.0,"ageing2FF":2,"ageing3FF":3,"npaResolution":23.0,"collected":20000.0},"myTasks":{"casesToday":0,"cashTobeDepositied":0.0,"ffContracts":7.0,"is30Plus6MOBContracts":3.0,"lastPlusCurrentMonthUnpaid":334.0,"ageing1FF":1,"ageing3FF":3,"stage3Contracts":34.0,"is3PlusBrokenPTP":3.0,"ageing2FF":2,"unpaidCCcases":12,"ageing4to12FF":5},"collectionSummary":{"totalCollectionMtd":3.0,"cashDDChkCollectionMtd":33.0,"digitalCollectionMtd":21.0,"totalCollectionFtd":0.0,"cashDDChkCollectionFtd":0.0,"digitalCollectionFtd":0.0,"activityDetails":{"customerContactedMtd":45.0,"customerVisitedMtd":2.0,"receiptsIssuedMtd":23.0,"ptpCountMtd":2.0,"ptpDuevsBrokenMtd":"10/20","customerContactedFtd":0.0,"customerVisitedFtd":0.0,"receiptsIssuedFtd":0.0,"ptpCountFtd":0.0,"ptpDuevsBrokenFtd":"10/20"}}}}''');
final landingPageAPINoDataResponse = json.decode(
    '''{"status": "success", "data": {"incentiveThisMonth": null,"performance": null, "myTasks": null, "collectionSummary": null}}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

class MockLandingPageSuccessApi extends Mock implements LandingPageApi {
  @override
  Future<LandingPageResponseModel> fetchLandingPageDetails(
      {required bool isSupervisor}) async {
    final value = LandingPageResponseModel.fromJson(landingPageAPIResponse);
    return Future.value(value);
  }
}

class MockLandingPageNoResponseApi extends Mock implements LandingPageApi {
  @override
  Future<LandingPageResponseModel> fetchLandingPageDetails(
      {required bool isSupervisor}) async {
    final value =
        LandingPageResponseModel.fromJson(landingPageAPINoDataResponse);
    return Future.value(value);
  }
}

class MockRollRateFailureApi extends Mock implements LandingPageApi {
  @override
  Future<LandingPageResponseModel> fetchLandingPageDetails(
      {required bool isSupervisor}) async {
    final value = LandingPageResponseModel.fromJson(failureResponse);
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
