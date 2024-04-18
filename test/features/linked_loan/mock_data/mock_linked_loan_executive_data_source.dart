import "dart:convert";

import "package:fos_collection/features/accounts/linked_loan/data/datasource/remote/linked_loan_executive_api.dart";
import "package:fos_collection/features/accounts/linked_loan/data/model/linked_loan_executive_response_model.dart";
import "package:mocktail/mocktail.dart";

final linkedExecutiveAPIResponse = json.decode(
    '''{"status":"success","data":[{"executiveName":"Gopinath","executiveContactNumber":null,"executiveSapCode":"100005585"},{"executiveName":"Disha Bhatt","executiveContactNumber":"9029145973","executiveSapCode":"27027484"}]}''');

final linkedLoanExecutiveAPINoDataResponse =
    json.decode('''{"status": "success", "data": null}}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

class MockLinkedLoanExecutiveSuccessApi extends Mock
    implements LinkedLoanExecutiveApi {
  @override
  Future<LinkedLoanExecutiveResponseModel> fetchLinkedLoans(
      String clusterId) async {
    final value =
        LinkedLoanExecutiveResponseModel.fromJson(linkedExecutiveAPIResponse);
    return Future.value(value);
  }
}

class MockLinkedLoanExecutiveNoResponsesApi extends Mock
    implements LinkedLoanExecutiveApi {
  @override
  Future<LinkedLoanExecutiveResponseModel> fetchLinkedLoans(
      String clusterId) async {
    final value = LinkedLoanExecutiveResponseModel.fromJson(
        linkedLoanExecutiveAPINoDataResponse);
    return Future.value(value);
  }
}

class MockLinkedLoanExecutiveFailureApi extends Mock
    implements LinkedLoanExecutiveApi {
  @override
  Future<LinkedLoanExecutiveResponseModel> fetchLinkedLoans(
      String clusterId) async {
    final value = LinkedLoanExecutiveResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}
