import "dart:convert";

import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/nach/data/data_source/ach_mandate_api.dart";
import "package:fos_collection/features/nach/data/model/emandate_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

final getEMandateAPIResponse =
    json.decode('''{"status":"success","data":"Success"}''');

final getEMandateAPINoDataResponse =
    json.decode('''{"status": "success", "data": null}''');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

class MockAchMandateSuccessApi extends Mock implements AchMandateApi {
  @override
  Future<EMandateResponseModel> getEMandateResult(
      {String? mobileNumber,
      String? requestType,
      String? loanAccountNumber}) async {
    final value = EMandateResponseModel.fromJson(getEMandateAPIResponse);
    return Future.value(value);
  }
}

class MockAchMandateNoResponseApi extends Mock implements AchMandateApi {
  @override
  Future<EMandateResponseModel> getEMandateResult(
      {String? mobileNumber,
      String? requestType,
      String? loanAccountNumber}) async {
    final value = EMandateResponseModel.fromJson(getEMandateAPINoDataResponse);
    return Future.value(value);
  }
}

class MockAchMandateFailureApi extends Mock implements AchMandateApi {
  @override
  Future<EMandateResponseModel> getEMandateResult(
      {String? mobileNumber,
      String? requestType,
      String? loanAccountNumber}) async {
    final value = EMandateResponseModel.fromJson(failureResponse);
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

List<ContactNumberEntity> getContactNumbers() {
  List<ContactNumberEntity> contactNumberList = [
    ContactNumberEntity(
        type: "PRIMARYMOBILENO",
        id: 35,
        isInvalidContactNumber: false,
        phoneNumber: "9619803979"),
    ContactNumberEntity(
        type: "ALTERNATEMOBILENO",
        id: 36,
        isInvalidContactNumber: false,
        phoneNumber: "7025940353")
  ];

  return contactNumberList;
}
