import "dart:convert";

import "package:fos_collection/features/nach/data/data_source/get_bank_accounts_api.dart";
import "package:fos_collection/features/nach/data/model/get_bank_accounts_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

final getBankAccountsAPIResponse = json.decode(
    '''{"status":"success","data":{"bankAccounts":[{"customerType":"Co-borrower","ifscCode":"HDFC67543","bankName":"SBI","accountNumber":"1234567890123457","accountHolderName":"Bala","accountType":"Current","isRegistered":true,"status":"Inactive","isNameMatched":true},{"customerType":"Borrower","ifscCode":"HDFC67543","bankName":"HDFC","accountNumber":"1234567890123456","accountHolderName":"Gopinath","accountType":"Savings","isRegistered":true,"status":"Active","isNameMatched":true},{"customerType":"Co-borrower","ifscCode":"HDFC67543","bankName":"UNION","accountNumber":"1234567890123458","accountHolderName":"Sameer","accountType":"Savings","isRegistered":false,"status":"Active","isNameMatched":true}]}}''');

final getBankAccountsAPINoDataResponse =
    json.decode('''{"status": "success", "data": {"bankAccounts": null}}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

class MockGetBankAccountsApi extends Mock implements GetBankAccountsApi {
  @override
  Future<GetBankAccountsResponseModel> getBankAccounts({String? hpaNo}) async {
    final value =
        GetBankAccountsResponseModel.fromJson(getBankAccountsAPIResponse);
    return Future.value(value);
  }
}

class MockGetBankAccountsNoResponseApi extends Mock
    implements GetBankAccountsApi {
  @override
  Future<GetBankAccountsResponseModel> getBankAccounts({String? hpaNo}) async {
    final value =
        GetBankAccountsResponseModel.fromJson(getBankAccountsAPINoDataResponse);
    return Future.value(value);
  }
}

class MockGetBankAccountsFailureApi extends Mock implements GetBankAccountsApi {
  @override
  Future<GetBankAccountsResponseModel> getBankAccounts({String? hpaNo}) async {
    final value = GetBankAccountsResponseModel.fromJson(failureResponse);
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
