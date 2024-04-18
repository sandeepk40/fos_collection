import "dart:convert";

import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/customer_details_entity.dart";
import "package:fos_collection/features/accounts/linked_loan/data/datasource/remote/linked_loan_filter_api.dart";
import "package:fos_collection/features/accounts/linked_loan/data/model/linked_loan_filter_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

final linkedLoanFilterAPIResponse = json.decode(
    '''{"status":"success","data":[{"type":"contractStatus","values":["Disposal Loss","Bad Debt","NPA","Probable NPA","Standard"],"displayName":"Contract Status","displayOrder":1,"multiSelect":true},{"type":"Executive","values":["Bala","Gopi","Sanjay","Dinesh"],"displayName":"Executive","displayOrder":2,"multiSelect":true},{"type":"businessLine","values":["BAU","BCV","BFE","BLM","BRE","BSO"],"displayName":"Business line","displayOrder":3,"multiSelect":true}]}''');
final linkedLoanFilterAPINoDataResponse =
    json.decode('''{"status": "success", "data": null}}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

class MockLinkedLoanFilterSuccessApi extends Mock
    implements LinkedLoanFilterApi {
  @override
  Future<LinkedLoanFiltersResponseModel> fetchLinkedLoansFilterData() async {
    final value =
        LinkedLoanFiltersResponseModel.fromJson(linkedLoanFilterAPIResponse);
    return Future.value(value);
  }
}

class MockLinkedLoanFilterNoResponseApi extends Mock
    implements LinkedLoanFilterApi {
  @override
  Future<LinkedLoanFiltersResponseModel> fetchLinkedLoansFilterData() async {
    final value = LinkedLoanFiltersResponseModel.fromJson(
        linkedLoanFilterAPINoDataResponse);
    return Future.value(value);
  }
}

class MockLinkedLoanFilterFailureApi extends Mock
    implements LinkedLoanFilterApi {
  @override
  Future<LinkedLoanFiltersResponseModel> fetchLinkedLoansFilterData() async {
    final value = LinkedLoanFiltersResponseModel.fromJson(failureResponse);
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

AccountDetailsEntity getAccountDetailsEntity() {
  AccountDetailsEntity accountDetailsEntity = AccountDetailsEntity(
      hpaNumber: "123456",
      customerDetailsEntity: CustomerDetailsEntity(clusterId: "765433"));
  return accountDetailsEntity;
}
