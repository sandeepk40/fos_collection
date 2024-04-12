import "dart:convert";

import "package:fos_collection/features/accounts/linked_loan/data/datasource/remote/linked_loan_api.dart";
import "package:fos_collection/features/accounts/linked_loan/data/model/linked_loan_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

final linkedLoanAPIResponse = json.decode(
    '''{"status":"success","data":{"totalNoOfAccounts":3,"linkedLoanDetails":[{"lineOfBusiness":"BAU","hpaNo":"5573540","contractStatus":"Disposal Loss","allocationUser":"100005737","executiveFirstName":null,"executiveLastName":null,"executiveContactNumber":null,"updatesCount":1,"dispositionAlerts":{"disposition":"Will not pay","subDisposition":"Customer in Jail","actionCode":"CP_JAILED","dispositionAlertDate":"2024-04-04T00:00:00"},"nonDispositionAlerts":{"legalInitiated":true,"legalInitiatedDate":"2023-07-04","paymentAmount":800000.0,"paymentDate":"2023-10-13T00:00:00","repossessionDate":"2023-07-04","repossessionStatus":"214675432345"}},{"lineOfBusiness":"BAU","hpaNo":"327364","contractStatus":"NPA","allocationUser":"100006167","executiveFirstName":null,"executiveLastName":null,"executiveContactNumber":null,"updatesCount":1,"dispositionAlerts":{"disposition":null,"subDisposition":null,"actionCode":null,"dispositionAlertDate":null},"nonDispositionAlerts":{"legalInitiated":null,"legalInitiatedDate":null,"paymentAmount":800000.0,"paymentDate":"2023-10-13T00:00:00","repossessionDate":null,"repossessionStatus":null}},{"lineOfBusiness":"BAU","hpaNo":"327365","contractStatus":"NPA","allocationUser":"100005519","executiveFirstName":null,"executiveLastName":null,"executiveContactNumber":null,"updatesCount":1,"dispositionAlerts":{"disposition":null,"subDisposition":null,"actionCode":null,"dispositionAlertDate":null},"nonDispositionAlerts":{"legalInitiated":null,"legalInitiatedDate":null,"paymentAmount":800000.0,"paymentDate":"2023-10-13T00:00:00","repossessionDate":null,"repossessionStatus":null}}]}}''');
final linkedLoanAPINoDataResponse =
    json.decode('''{"status": "success", "data": null}}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

class MockLinkedLoanSuccessApi extends Mock implements LinkedLoanApi {
  @override
  Future<LinkedLoanResponseModel> fetchLinkedLoans(
      String clusterId, String hpaNumber,
      {int? pageNumber,
      int? pageSize,
      String? searchText,
      String? contactStatus,
      String? businessLine,
      String? executiveSapCode}) async {
    final value = LinkedLoanResponseModel.fromJson(linkedLoanAPIResponse);
    return Future.value(value);
  }
}

class MockLinkedLoanNoResponseApi extends Mock implements LinkedLoanApi {
  @override
  Future<LinkedLoanResponseModel> fetchLinkedLoans(
      String clusterId, String hpaNumber,
      {int? pageNumber,
      int? pageSize,
      String? searchText,
      String? contactStatus,
      String? businessLine,
      String? executiveSapCode}) async {
    final value = LinkedLoanResponseModel.fromJson(linkedLoanAPINoDataResponse);
    return Future.value(value);
  }
}

class MockLinkedLoanFailureApi extends Mock implements LinkedLoanApi {
  @override
  Future<LinkedLoanResponseModel> fetchLinkedLoans(
      String clusterId, String hpaNumber,
      {int? pageNumber,
      int? pageSize,
      String? searchText,
      String? contactStatus,
      String? businessLine,
      String? executiveSapCode}) async {
    final value = LinkedLoanResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}
