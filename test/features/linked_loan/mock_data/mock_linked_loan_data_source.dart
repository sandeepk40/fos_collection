import "dart:convert";

import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/account_details_entity.dart";
import "package:fos_collection/features/accounts/linked_loan/data/datasource/remote/linked_loan_api.dart";
import "package:fos_collection/features/accounts/linked_loan/data/model/linked_loan_response_model.dart";
import "package:fos_collection/features/accounts/linked_loan/presentation/ui/linked_loan_screen_actions.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/call_status_api.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/online_call_api.dart";
import "package:fos_collection/features/common/account/data/model/call_status_resp_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_request_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_response_model.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/latlong/data/datasource/remote/lat_long_api.dart";
import "package:fos_collection/features/common/latlong/data/model/lat_long_response_model.dart";
import "package:mocktail/mocktail.dart";

import "../../common/testable_widget_wrapper.dart";

final linkedLoanAPIResponse = json.decode('''
    {"status":"success","data":{"totalNoOfAccounts":3,
    "linkedLoanDetails":[
    {"lineOfBusiness":"BAU","hpaNo":"5573540", "isAllocatedUser": true,
        "isAllocatedToMyReportee": false,
    "contractStatus":"Disposal Loss","allocationUser":"100005737","executiveFirstName":null,
    "executiveLastName":null,"executiveContactNumber":null,"updatesCount":1,
    "dispositionAlerts":{"disposition":"Will not pay","subDisposition":"Customer in Jail",
    "actionCode":"CP_JAILED","dispositionAlertDate":"2024-04-04T00:00:00"},
    "nonDispositionAlerts":{"legalInitiated":true,"legalInitiatedDate":"2023-07-04",
    "paymentAmount":800000.0,"paymentDate":"2023-10-13T00:00:00",
    "repossessionDate":"2023-07-04","repossessionStatus":"214675432345"}},
    
    {"lineOfBusiness":"BAU","hpaNo":"327364","contractStatus":"NPA",
    "allocationUser":"100006167","executiveFirstName":null,"executiveLastName":null,
    "executiveContactNumber":null,"updatesCount":1,
    "dispositionAlerts":{"disposition":null,"subDisposition":null,"actionCode":null,
    "dispositionAlertDate":null},
    "nonDispositionAlerts":{"legalInitiated":null,"legalInitiatedDate":null,
    "paymentAmount":800000.0,"paymentDate":"2023-10-13T00:00:00","repossessionDate":null,
    "repossessionStatus":null}},
    
    {"lineOfBusiness":"BAU","hpaNo":"327365","contractStatus":"NPA",
    "allocationUser":"100005519","executiveFirstName":null,"executiveLastName":null,
    "executiveContactNumber":null,"updatesCount":1,
    "dispositionAlerts":{"disposition":null,"subDisposition":null,"actionCode":null,"dispositionAlertDate":null},
    "nonDispositionAlerts":{"legalInitiated":null,"legalInitiatedDate":null,"paymentAmount":800000.0,"paymentDate":"2023-10-13T00:00:00",
    "repossessionDate":null,"repossessionStatus":null}}],
    "primaryBorrowerContactNumberList": [
      {
        "primaryBorrowerContactNumberId": 1,
        "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
        "contactNumber": "898989898",
        "isMobileNo": true,
        "isMainContact": true
      },
      {
        "primaryBorrowerContactNumberId": 4,
        "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
        "contactNumber": "8899889988",
        "isMobileNo": true,
        "isMainContact": false
      },
      {
        "primaryBorrowerContactNumberId": 2,
        "primaryBorrowerContactNumberType": "ALTERNATEMOBILENO",
        "contactNumber": "6666222288",
        "isMobileNo": true,
        "isMainContact": true
      },
      {
        "primaryBorrowerContactNumberId": 3,
        "primaryBorrowerContactNumberType": "ALTERNATEMOBILENO",
        "contactNumber": "7233733373",
        "isMobileNo": true,
        "isMainContact": true
      }
    ],
    "contactAddress": [
      {
        "primaryBorrowerAddressId": 1,
        "primaryBorrowerAddressType": "Permanent",
        "addressLine1": "JAMEELASKADIRUR BRANCH POST OFFICENEAR AROGYA KENDRA USSANMOTTAKADIRUR KANNURERUVATTI  CT THALASSERY TLKKERALA670642,",
        "addressLine2": "",
        "addressLine3": "",
        "city": "",
        "state": "",
        "createdDt": "2024-04-11T18:30:00.000+00:00",
        "updatedDt": "2024-04-11T18:30:00.000+00:00",
        "mainContact": false,
        "invalidAddress": false
      },
      {
        "primaryBorrowerAddressId": 2,
        "primaryBorrowerAddressType": "OFFICE",
        "addressLine1": "hsr",
        "addressLine2": "bomanahalli",
        "addressLine3": "secter-6",
        "city": "Bang",
        "state": "KA",
        "createdDt": "2024-04-11T18:30:00.000+00:00",
        "updatedDt": "2024-04-11T18:30:00.000+00:00",
        "mainContact": false,
        "invalidAddress": false
      },
      {
        "primaryBorrowerAddressId": 3,
        "primaryBorrowerAddressType": "CURRENT",
        "addressLine1": "hsr1",
        "addressLine2": "bomanahalli1",
        "addressLine3": "secter-6",
        "city": "Bang",
        "state": "KA",
        "createdDt": "2024-04-11T18:30:00.000+00:00",
        "updatedDt": "2024-04-11T18:30:00.000+00:00",
        "mainContact": true,
        "invalidAddress": true
      },
      {
        "primaryBorrowerAddressId": 4,
        "primaryBorrowerAddressType": "OFFICE",
        "addressLine1": "hsr",
        "addressLine2": "bomanahalli",
        "addressLine3": "secter-6",
        "city": "Bang",
        "state": "KA",
        "createdDt": "2024-04-11T18:30:00.000+00:00",
        "updatedDt": "2024-04-11T18:30:00.000+00:00",
        "mainContact": false,
        "invalidAddress": false
      },
      {
        "primaryBorrowerAddressId": 6,
        "primaryBorrowerAddressType": "CURRENT",
        "addressLine1": "hsr1",
        "addressLine2": "bomanahalli1",
        "addressLine3": "secter-6",
        "city": "Bang",
        "state": "KA",
        "createdDt": "2024-04-11T18:30:00.000+00:00",
        "updatedDt": "2024-04-11T18:30:00.000+00:00",
        "mainContact": true,
        "invalidAddress": true
      }
    ]
    }}
    ''');

final linkedLoanAPIReporteeResponse = json.decode(
    '''{"status":"success","data":{"totalNoOfAccounts":1,"totalCount":0,"linkedLoanDetails":[{"lineOfBusiness":"BSO","hpaNo":"8333578","contractStatus":"Standard","allocationUser":"100005631","executiveName":"Faiyyaz Shaikh","updatesCount":0,"isAllocatedUser":false,"isAllocatedToMyReportee":true,"dispositionAlerts":null,"nonDispositionAlerts":{"legalInitiated":false,"paymentAmount":7000.0,"paymentDate":"2024-04-12","repossessionStatus":"FALSE"}}],"primaryBorrowerContactNumberList":[{"primaryBorrowerContactNumberId":41538,"primaryBorrowerContactNumberType":"PRIMARYMOBILENO","contactNumber":"9461477447","isMobileNo":null,"isMainContact":true,"createdDt":"2023-05-02T01:35:10.275+00:00","updatedDt":"2023-05-02T01:35:10.275+00:00","invalidContactNumber":false}],"contactAddress":[{"primaryBorrowerAddressId":94994,"primaryBorrowerAddressType":"PERMANENT","addressLine1":"ROOM NO 13 SHIV SHAKTI CHAW MALAD EAST SUB POST OFFICE CUTTING NO 10 NEAR GAURI SHANKAR HALL MALAD EAST AAGMAN, MALAD EAST GREATER MUMBAI TLK  MAHARASHTRA 400097","addressLine2":null,"addressLine3":null,"city":null,"state":null,"createdDt":"2023-05-02T01:35:10.275+00:00","updatedDt":"2023-05-02T01:35:10.275+00:00","invalidAddress":false,"mainContact":true},{"primaryBorrowerAddressId":94993,"primaryBorrowerAddressType":"OFFICE","addressLine1":"ROOM NO 13 SHIV SHAKTI CHAW MALAD EAST SUB POST OFFICE CUTTING NO 10 NEAR GAURI SHANKAR HALL MALAD EAST AAGMAN, MALAD EAST GREATER MUMBAI TLK  MAHARASHTRA 400097","addressLine2":null,"addressLine3":null,"city":null,"state":null,"createdDt":"2023-05-02T01:35:10.275+00:00","updatedDt":"2023-05-02T01:35:10.275+00:00","invalidAddress":false,"mainContact":true}]}}''');
final linkedLoanAPINotAllocatedToUserResponse = json.decode(
    '''{"status":"success","data":{"totalNoOfAccounts":1,"totalCount":0,"linkedLoanDetails":[{"lineOfBusiness":"BSO","hpaNo":"8333578","contractStatus":"Standard","allocationUser":"100005631","executiveName":"Faiyyaz Shaikh","updatesCount":0,"isAllocatedUser":false,"isAllocatedToMyReportee":false,"dispositionAlerts":null,"nonDispositionAlerts":{"legalInitiated":false,"paymentAmount":7000.0,"paymentDate":"2024-04-12","repossessionStatus":"FALSE"}}],"primaryBorrowerContactNumberList":[{"primaryBorrowerContactNumberId":41538,"primaryBorrowerContactNumberType":"PRIMARYMOBILENO","contactNumber":"9461477447","isMobileNo":null,"isMainContact":true,"createdDt":"2023-05-02T01:35:10.275+00:00","updatedDt":"2023-05-02T01:35:10.275+00:00","invalidContactNumber":false}],"contactAddress":[{"primaryBorrowerAddressId":94994,"primaryBorrowerAddressType":"PERMANENT","addressLine1":"ROOM NO 13 SHIV SHAKTI CHAW MALAD EAST SUB POST OFFICE CUTTING NO 10 NEAR GAURI SHANKAR HALL MALAD EAST AAGMAN, MALAD EAST GREATER MUMBAI TLK  MAHARASHTRA 400097","addressLine2":null,"addressLine3":null,"city":null,"state":null,"createdDt":"2023-05-02T01:35:10.275+00:00","updatedDt":"2023-05-02T01:35:10.275+00:00","invalidAddress":false,"mainContact":true},{"primaryBorrowerAddressId":94993,"primaryBorrowerAddressType":"OFFICE","addressLine1":"ROOM NO 13 SHIV SHAKTI CHAW MALAD EAST SUB POST OFFICE CUTTING NO 10 NEAR GAURI SHANKAR HALL MALAD EAST AAGMAN, MALAD EAST GREATER MUMBAI TLK  MAHARASHTRA 400097","addressLine2":null,"addressLine3":null,"city":null,"state":null,"createdDt":"2023-05-02T01:35:10.275+00:00","updatedDt":"2023-05-02T01:35:10.275+00:00","invalidAddress":false,"mainContact":true}]}}''');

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

class MockLinkedLoanSuccessApiWithReportee extends Mock
    implements LinkedLoanApi {
  @override
  Future<LinkedLoanResponseModel> fetchLinkedLoans(String clusterId,
      {String? hpaNumber,
      int? pageNumber,
      int? pageSize,
      String? searchText,
      String? contractStatus,
      String? businessLines,
      String? executiveSapCodes}) async {
    final value =
        LinkedLoanResponseModel.fromJson(linkedLoanAPIReporteeResponse);
    return Future.value(value);
  }
}

class MockLinkedLoanSuccessApiWithNotAllocatedToUser extends Mock
    implements LinkedLoanApi {
  @override
  Future<LinkedLoanResponseModel> fetchLinkedLoans(String clusterId,
      {String? hpaNumber,
      int? pageNumber,
      int? pageSize,
      String? searchText,
      String? contractStatus,
      String? businessLines,
      String? executiveSapCodes}) async {
    final value = LinkedLoanResponseModel.fromJson(
        linkedLoanAPINotAllocatedToUserResponse);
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

class MockLatLongApi extends Mock implements LatLongApi {
  @override
  Future<LatLongResponseModel> fetchLatLong({
    String? address,
  }) {
    final value = LatLongResponseModel(
        status: "success",
        resultData: ResultData(results: [
          GeometryData(
            geometry: Geometry(location: LocationData()),
          )
        ]));
    return Future.value(value);
  }
}

class MockLinkedLoanScreenActions extends Mock
    implements LinkedLoanScreenActions {
  @override
  Future<void> navigateToAccountDetailScreen(BuildContext context,
      {String? hpaNumber,
      List<ContactNumberEntity>? contactNumbers,
      String? userName}) async {
    collectionGlobalNavigatorKey.currentState?.push(accountDetailsScreen);
  }

  @override
  Future<void> onRecordPTPAndMOMButtonTap(
      BuildContext context, String? hpaNumber,
      {AccountDetailsEntity? accountDetailsEntity}) async {
    collectionGlobalNavigatorKey.currentState?.push(recordPtpScreen);
  }

  @override
  Future<void> onPaymentButtonTap(BuildContext context, String? hpaNumber,
      {AccountDetailsEntity? accountDetailsEntity}) async {
    collectionGlobalNavigatorKey.currentState?.push(recordPtpScreen);
  }
}
