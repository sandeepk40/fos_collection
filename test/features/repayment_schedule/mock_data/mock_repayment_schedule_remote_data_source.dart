import "dart:convert";

import "package:fos_collection/features/accounts/repayment_schedule/data/datasource/remote/repayment_schedule_api.dart";
import "package:fos_collection/features/accounts/repayment_schedule/data/model/repayment_schedule_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

final repaymentScheduleSuccessResponse = json.decode('''{
  "status": "success",
  "data": [
      {
        "installmentNumber": 1,
        "installmentAmount": 8938,
        "dueDate": "10 May 2024"
      },
      {
        "installmentNumber": 2,
        "installmentAmount": 8921,
        "dueDate": "13 April 2013"
      }
    ]
}''');

final failureResponse = json.decode('''
{
"status":"failure",
"data":null,
"errorCode":"400",
"errorResponse":{
"code":"400",
"messages":[
""]
}
}''');

class MockRepaymentScheduleApi extends Mock implements RepaymentScheduleApi {
  @override
  Future<RepaymentScheduleResponseModel> fetchRepaymentSchedule(
      {String? hpaNumber}) async {
    final value = RepaymentScheduleResponseModel.fromJson(
        repaymentScheduleSuccessResponse);
    return Future.value(value);
  }
}

class MockRepaymentScheduleFailureApi extends Mock
    implements RepaymentScheduleApi {
  @override
  Future<RepaymentScheduleResponseModel> fetchRepaymentSchedule(
      {String? hpaNumber}) async {
    final value = RepaymentScheduleResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}
