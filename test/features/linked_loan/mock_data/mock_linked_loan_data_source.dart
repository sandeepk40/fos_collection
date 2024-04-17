import "dart:convert";

import "package:fos_collection/features/accounts/linked_loan/data/datasource/remote/linked_loan_api.dart";
import "package:fos_collection/features/accounts/linked_loan/data/model/linked_loan_response_model.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/call_status_api.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/online_call_api.dart";
import "package:fos_collection/features/common/account/data/model/call_status_resp_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_request_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_response_model.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:mocktail/mocktail.dart";

final linkedLoanAPIResponse = json.decode(
    '''{"status":"success","data":{"totalNoOfAccounts":3,"linkedLoanDetails":[{"lineOfBusiness":"BAU","hpaNo":"5573540","contractStatus":"Disposal Loss","allocationUser":"100005737","executiveFirstName":null,"executiveLastName":null,"executiveContactNumber":null,"updatesCount":1,"dispositionAlerts":{"disposition":"Will not pay","subDisposition":"Customer in Jail","actionCode":"CP_JAILED","dispositionAlertDate":"2024-04-04T00:00:00"},"nonDispositionAlerts":{"legalInitiated":true,"legalInitiatedDate":"2023-07-04","paymentAmount":800000.0,"paymentDate":"2023-10-13T00:00:00","repossessionDate":"2023-07-04","repossessionStatus":"214675432345"}},{"lineOfBusiness":"BAU","hpaNo":"327364","contractStatus":"NPA","allocationUser":"100006167","executiveFirstName":null,"executiveLastName":null,"executiveContactNumber":null,"updatesCount":1,"dispositionAlerts":{"disposition":null,"subDisposition":null,"actionCode":null,"dispositionAlertDate":null},"nonDispositionAlerts":{"legalInitiated":null,"legalInitiatedDate":null,"paymentAmount":800000.0,"paymentDate":"2023-10-13T00:00:00","repossessionDate":null,"repossessionStatus":null}},{"lineOfBusiness":"BAU","hpaNo":"327365","contractStatus":"NPA","allocationUser":"100005519","executiveFirstName":null,"executiveLastName":null,"executiveContactNumber":null,"updatesCount":1,"dispositionAlerts":{"disposition":null,"subDisposition":null,"actionCode":null,"dispositionAlertDate":null},"nonDispositionAlerts":{"legalInitiated":null,"legalInitiatedDate":null,"paymentAmount":800000.0,"paymentDate":"2023-10-13T00:00:00","repossessionDate":null,"repossessionStatus":null}}]}}''');
final linkedLoanAPINoDataResponse =
    json.decode('''{"status": "success", "data": null}}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');
final onlineCallResponse = json.decode(
    '''{"status":"success","data":{"message":"Call successfully placed","status":"success","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');

final callStatusResponse = json.decode(
    '''{"status":"success","data":{"message":"Knowlarity info","status":"COMPLETED","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');
final callStatusResponseNotConnected = json.decode(
    '''{"status":"success","data":{"message":"Knowlarity info","status":"Not Connected","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');

class MockLinkedLoanSuccessApi extends Mock implements LinkedLoanApi {
  @override
  Future<LinkedLoanResponseModel> fetchLinkedLoans(String clusterId,
      {String? hpaNumber,
      int? pageNumber,
      int? pageSize,
      String? searchText,
      String? contractStatus,
      String? businessLines,
      String? executiveSapCodes}) async {
    final value = LinkedLoanResponseModel.fromJson(linkedLoanAPIResponse);
    return Future.value(value);
  }
}

class MockLinkedLoanNoResponseApi extends Mock implements LinkedLoanApi {
  @override
  Future<LinkedLoanResponseModel> fetchLinkedLoans(String clusterId,
      {String? hpaNumber,
      int? pageNumber,
      int? pageSize,
      String? searchText,
      String? contractStatus,
      String? businessLines,
      String? executiveSapCodes}) async {
    final value = LinkedLoanResponseModel.fromJson(linkedLoanAPINoDataResponse);
    return Future.value(value);
  }
}

class MockCallStatusCompletedApi extends Mock implements CallStatusApi {
  @override
  Future<CallStatusResponseModel> getCallStatus({String? callerId}) async {
    final CallStatusResponseModel response = CallStatusResponseModel(
        status: "success",
        data: CallStatusDetailsResponseModel(
            callId: "123456", message: "test", status: "COMPLETED"));

    return Future.value(response);
  }
}

class MockOnlineCallFailureApi extends Mock implements OnlineCallApi {
  @override
  Future<OnlineCallResponseModel> requestOnlineCall(
      {OnlineCallRequestModel? onlineCallRequestModel}) async {
    final value = OnlineCallResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}

class MockOnlineCallApi extends Mock implements OnlineCallApi {
  @override
  Future<OnlineCallResponseModel> requestOnlineCall(
      {OnlineCallRequestModel? onlineCallRequestModel}) async {
    final value = OnlineCallResponseModel.fromJson(onlineCallResponse);
    return Future.value(value);
  }
}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

class MockLinkedLoanFailureApi extends Mock implements LinkedLoanApi {
  @override
  Future<LinkedLoanResponseModel> fetchLinkedLoans(String clusterId,
      {String? hpaNumber,
      int? pageNumber,
      int? pageSize,
      String? searchText,
      String? contractStatus,
      String? businessLines,
      String? executiveSapCodes}) async {
    final value = LinkedLoanResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}
