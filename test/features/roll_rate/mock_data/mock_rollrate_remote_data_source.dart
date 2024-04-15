import "dart:convert";

import "package:fos_collection/features/roll_rate/data/datasource/remote/roll_rate_api.dart";
import "package:fos_collection/features/roll_rate/data/model/roll_rate_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

final rollRateAPIResponse = json.decode(
    '''{"status":"success","data":{"contracts":[{"parameter":"Rollback","noOfContracts":10,"ageing":"1","percentage":"40.23"},{"parameter":"Forward flow","noOfContracts":2,"ageing":"1","percentage":"20.12"},{"parameter":"Stabilized","noOfContracts":2,"ageing":"1","percentage":"10.12"},{"parameter":"Normal flow","noOfContracts":10,"ageing":"1","percentage":"40.23"}]}}''');
final rollRateAPINoDataResponse =
    json.decode('''{"status": "success", "data": {"contracts": null}}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

class MockRollRateSuccessApi extends Mock implements RollRateApi {
  @override
  Future<RollRateResponseModel> getRollRateDetails() async {
    final value = RollRateResponseModel.fromJson(rollRateAPIResponse);
    return Future.value(value);
  }
}

class MockRollRateNoResponseApi extends Mock implements RollRateApi {
  @override
  Future<RollRateResponseModel> getRollRateDetails() async {
    final value = RollRateResponseModel.fromJson(rollRateAPINoDataResponse);
    return Future.value(value);
  }
}

class MockRollRateFailureApi extends Mock implements RollRateApi {
  @override
  Future<RollRateResponseModel> getRollRateDetails() async {
    final value = RollRateResponseModel.fromJson(failureResponse);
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
