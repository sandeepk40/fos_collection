import "dart:convert";

import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/utils/location_helper.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/call_status_api.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/online_call_api.dart";
import "package:fos_collection/features/common/account/data/model/call_status_resp_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_request_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_response_model.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/srp/data/datasource/srp_api.dart";
import "package:fos_collection/features/srp/data/model/srp_response_model.dart";
import "package:fos_collection/features/srp/domain/entities/srp_entity.dart";
import "package:fos_collection/features/srp/presentation/ui/srp_screen_actions.dart";
import "package:geolocator/geolocator.dart";
import "package:google_maps_directions/google_maps_directions.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../common/testable_widget_wrapper.dart";

final srpSuccessAPIResponse = json.decode('''{
  "status": "success", "data": { "count": 5, "srpAccountDetails": [{"address": "Dariyapur Darwaja","latitude": "23.03762419671026","longitude": "72.59305626873837","account": [{"firstName": "Krunal Sahani","entityName": "Krunal Sahani","isIndivdual": true,"clusterId": "60000332776","loanAccountNumber": "001000000279","overdueDemand": 101996,"currentDemand": 0,"dueDate": "02 May 2024","currentDPD": "111","isCCReferred": false,"accountStatus": "NPC",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "FINNONE",
            "isFollowup": false,
            "sr_visit_req_stat": false,
            "branchCode": "BAN",
            "contactNumber": [
              {
                "primaryBorrowerContactNumberId": 173,
                "primaryBorrowerContactNumberType": "ALTERNATEMOBILENO",
                "contactNumber": "7025940353",
                "isMobileNo": null,
                "isMainContact": null,
                "createdDt": "2023-05-02T01:35:10.275+00:00",
                "updatedDt": "2023-05-02T01:35:10.275+00:00",
                "invalidContactNumber": false
              },
              {
                "primaryBorrowerContactNumberId": 174,
                "primaryBorrowerContactNumberType": "ALTERNATEMOBILENO",
                "contactNumber": "9173917261",
                "isMobileNo": null,
                "isMainContact": null,
                "createdDt": "2023-05-02T01:35:10.275+00:00",
                "updatedDt": "2023-05-02T01:35:10.275+00:00",
                "invalidContactNumber": false
              }
            ]
          },
          {
        "firstName": "",
        "entityName": "MR. GANGARAM RAMESH WAGHMARE",
        "isIndivdual": true,
        "clusterId": "60006686542",
        "loanAccountNumber": "7224601",
        "overdueDemand": 6520,
        "currentDemand": 0,
        "dueDate": "15 May 2024",
        "openingDPD": "0",
        "currentDPD": "2",
        "lastEMIDate": "14 Mar 2025",
        "isCCReferred": false,
        "accountStatus": "DL",
        "isAllocatedUser": true,
        "isAllocatedToMyReportee": false,
        "accountType": "AUTOFIN",
        "isFollowup": false,
        "sr_visit_req_stat": false,
        "branchCode": "KHO",
        "contactNumber": [
          {
            "primaryBorrowerContactNumberId": 34109,
            "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
            "contactNumber": "9461477447",
            "isMobileNo": null,
            "isMainContact": null,
            "createdDt": "2023-05-02T01:35:10.275+00:00",
            "updatedDt": "2023-05-02T01:35:10.275+00:00",
            "invalidContactNumber": false
          }
        ]
      }
        ]
      },
      {
        "address": "Ashram Road",
        "latitude": "23.044961495704094",
        "longitude": "72.57013786688204",
        "account": [
          {
            "firstName": "MISS. ZUBEDA",
            "entityName": "MISS. ZUBEDA",
            "isIndivdual": true,
            "clusterId": "60018141821",
            "loanAccountNumber": "9117127",
            "overdueDemand": 31900,
            "currentDemand": 0,
            "dueDate": "05 May 2024",
            "openingDPD": "0",
            "currentDPD": "11",
            "lastEMIDate": "05 Jun 2028",
            "isCCReferred": false,
            "accountStatus": "BD",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "AUTOFIN",
            "isFollowup": false,
            "sr_visit_req_stat": false,
            "branchCode": "MAM",
            "contactNumber": [
              {
                "primaryBorrowerContactNumberId": 47903,
                "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
                "contactNumber": "9461477447",
                "isMobileNo": null,
                "isMainContact": null,
                "createdDt": "2023-05-02T01:35:10.275+00:00",
                "updatedDt": "2023-05-02T01:35:10.275+00:00",
                "invalidContactNumber": false
              }
            ]
          }
        ]
      },
      {
        "address": "Iskon Cross Road",
        "latitude": "23.0273316623769",
        "longitude": "72.50848735863431",
        "account": [
          {
            "firstName": "Ram Gupta",
            "entityName": "Ram Gupta",
            "isIndivdual": true,
            "clusterId": "60000332779",
            "loanAccountNumber": "001000000322",
            "overdueDemand": 65463,
            "currentDemand": 0,
            "dueDate": "10 May 2024",
            "currentDPD": "72",
            "isCCReferred": false,
            "accountStatus": "HBC",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "FINNONE",
            "isFollowup": false,
            "sr_visit_req_stat": false,
            "branchCode": "BAN",
            "contactNumber": [
              {
                "primaryBorrowerContactNumberId": 209,
                "primaryBorrowerContactNumberType": "ALTERNATEMOBILENO",
                "contactNumber": "7025940353",
                "isMobileNo": null,
                "isMainContact": null,
                "createdDt": "2023-05-02T01:35:10.275+00:00",
                "updatedDt": "2023-05-02T01:35:10.275+00:00",
                "invalidContactNumber": false
              }
            ]
          }
        ]
      },
      {
        "address": "Gujarat University",
        "latitude": "23.03636755805894",
        "longitude": "72.54662590921163",
        "account": [
          {
            "firstName": "MR. NAVAL ANANT AMBULKAR",
            "entityName": "MR. NAVAL ANANT AMBULKAR",
            "isIndivdual": true,
            "clusterId": "60016650645",
            "loanAccountNumber": "8803154",
            "overdueDemand": 22650,
            "currentDemand": 0,
            "dueDate": "10 May 2024",
            "openingDPD": "51",
            "currentDPD": "67",
            "lastEMIDate": "10 Mar 2028",
            "isCCReferred": false,
            "accountStatus": "HBC",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "AUTOFIN",
            "isFollowup": false,
            "sr_visit_req_stat": false,
            "branchCode": "MRD",
            "contactNumber": [
              {
                "primaryBorrowerContactNumberId": 45527,
                "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
                "contactNumber": "9461477447",
                "isMobileNo": null,
                "isMainContact": null,
                "createdDt": "2023-05-02T01:35:10.275+00:00",
                "updatedDt": "2023-05-02T01:35:10.275+00:00",
                "invalidContactNumber": false
              }
            ]
          }
        ]
      }
    ]
  }
}''');

final srpWithNoContactDataAPIResponse = json.decode('''{
  "status": "success", "data": { "count": 5, "srpAccountDetails": [{"address": "Dariyapur Darwaja","latitude": "23.03762419671026","longitude": "72.59305626873837","account": [{"firstName": "Krunal Sahani","entityName": "Krunal Sahani","isIndivdual": true,"clusterId": "60000332776","loanAccountNumber": "001000000279","overdueDemand": 101996,"currentDemand": 0,"dueDate": "02 May 2024","currentDPD": "111","isCCReferred": false,"accountStatus": "NPC",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "FINNONE",
            "isFollowup": false,
            "sr_visit_req_stat": false,
            "branchCode": "BAN",
            "contactNumber": []
          },
          {
        "firstName": "",
        "entityName": "MR. GANGARAM RAMESH WAGHMARE",
        "isIndivdual": true,
        "clusterId": "60006686542",
        "loanAccountNumber": "7224601",
        "overdueDemand": 6520,
        "currentDemand": 0,
        "dueDate": "15 May 2024",
        "openingDPD": "0",
        "currentDPD": "2",
        "lastEMIDate": "14 Mar 2025",
        "isCCReferred": false,
        "accountStatus": "DL",
        "isAllocatedUser": true,
        "isAllocatedToMyReportee": false,
        "accountType": "AUTOFIN",
        "isFollowup": false,
        "sr_visit_req_stat": false,
        "branchCode": "KHO",
        "contactNumber": [
          {
            "primaryBorrowerContactNumberId": 34109,
            "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
            "contactNumber": "9461477447",
            "isMobileNo": null,
            "isMainContact": null,
            "createdDt": "2023-05-02T01:35:10.275+00:00",
            "updatedDt": "2023-05-02T01:35:10.275+00:00",
            "invalidContactNumber": false
          }
        ]
      }
        ]
      },
      {
        "address": "Ashram Road",
        "latitude": "23.044961495704094",
        "longitude": "72.57013786688204",
        "account": [
          {
            "firstName": "MISS. ZUBEDA",
            "entityName": "MISS. ZUBEDA",
            "isIndivdual": true,
            "clusterId": "60018141821",
            "loanAccountNumber": "9117127",
            "overdueDemand": 31900,
            "currentDemand": 0,
            "dueDate": "05 May 2024",
            "openingDPD": "0",
            "currentDPD": "11",
            "lastEMIDate": "05 Jun 2028",
            "isCCReferred": false,
            "accountStatus": "BD",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "AUTOFIN",
            "isFollowup": false,
            "sr_visit_req_stat": false,
            "branchCode": "MAM",
            "contactNumber": [
              {
                "primaryBorrowerContactNumberId": 47903,
                "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
                "contactNumber": "9461477447",
                "isMobileNo": null,
                "isMainContact": null,
                "createdDt": "2023-05-02T01:35:10.275+00:00",
                "updatedDt": "2023-05-02T01:35:10.275+00:00",
                "invalidContactNumber": false
              }
            ]
          }
        ]
      },
      {
        "address": "Iskon Cross Road",
        "latitude": "23.0273316623769",
        "longitude": "72.50848735863431",
        "account": [
          {
            "firstName": "Ram Gupta",
            "entityName": "Ram Gupta",
            "isIndivdual": true,
            "clusterId": "60000332779",
            "loanAccountNumber": "001000000322",
            "overdueDemand": 65463,
            "currentDemand": 0,
            "dueDate": "10 May 2024",
            "currentDPD": "72",
            "isCCReferred": false,
            "accountStatus": "HBC",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "FINNONE",
            "isFollowup": false,
            "sr_visit_req_stat": false,
            "branchCode": "BAN",
            "contactNumber": [
              {
                "primaryBorrowerContactNumberId": 209,
                "primaryBorrowerContactNumberType": "ALTERNATEMOBILENO",
                "contactNumber": "7025940353",
                "isMobileNo": null,
                "isMainContact": null,
                "createdDt": "2023-05-02T01:35:10.275+00:00",
                "updatedDt": "2023-05-02T01:35:10.275+00:00",
                "invalidContactNumber": false
              }
            ]
          }
        ]
      },
      {
        "address": "Gujarat University",
        "latitude": "23.03636755805894",
        "longitude": "72.54662590921163",
        "account": [
          {
            "firstName": "MR. NAVAL ANANT AMBULKAR",
            "entityName": "MR. NAVAL ANANT AMBULKAR",
            "isIndivdual": true,
            "clusterId": "60016650645",
            "loanAccountNumber": "8803154",
            "overdueDemand": 22650,
            "currentDemand": 0,
            "dueDate": "10 May 2024",
            "openingDPD": "51",
            "currentDPD": "67",
            "lastEMIDate": "10 Mar 2028",
            "isCCReferred": false,
            "accountStatus": "HBC",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "AUTOFIN",
            "isFollowup": false,
            "sr_visit_req_stat": false,
            "branchCode": "MRD",
            "contactNumber": [
              {
                "primaryBorrowerContactNumberId": 45527,
                "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
                "contactNumber": "9461477447",
                "isMobileNo": null,
                "isMainContact": null,
                "createdDt": "2023-05-02T01:35:10.275+00:00",
                "updatedDt": "2023-05-02T01:35:10.275+00:00",
                "invalidContactNumber": false
              }
            ]
          }
        ]
      }
    ]
  }
}''');

final srpWithSingleContactDataAPIResponse = json.decode('''{
  "status": "success", "data": { "count": 5, "srpAccountDetails": [{"address": "Dariyapur Darwaja","latitude": "23.03762419671026","longitude": "72.59305626873837","account": [{"firstName": "Krunal Sahani","entityName": "Krunal Sahani","isIndivdual": true,"clusterId": "60000332776","loanAccountNumber": "001000000279","overdueDemand": 101996,"currentDemand": 0,"dueDate": "02 May 2024","currentDPD": "111","isCCReferred": false,"accountStatus": "NPC",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "FINNONE",
            "isFollowup": false,
            "sr_visit_req_stat": false,
            "branchCode": "BAN",
            "contactNumber": [
            {
                "primaryBorrowerContactNumberId": 209,
                "primaryBorrowerContactNumberType": "ALTERNATEMOBILENO",
                "contactNumber": "7025940353",
                "isMobileNo": null,
                "isMainContact": null,
                "createdDt": "2023-05-02T01:35:10.275+00:00",
                "updatedDt": "2023-05-02T01:35:10.275+00:00",
                "invalidContactNumber": false
              }
            ]
          },
          {
        "firstName": "",
        "entityName": "MR. GANGARAM RAMESH WAGHMARE",
        "isIndivdual": true,
        "clusterId": "60006686542",
        "loanAccountNumber": "7224601",
        "overdueDemand": 6520,
        "currentDemand": 0,
        "dueDate": "15 May 2024",
        "openingDPD": "0",
        "currentDPD": "2",
        "lastEMIDate": "14 Mar 2025",
        "isCCReferred": false,
        "accountStatus": "DL",
        "isAllocatedUser": true,
        "isAllocatedToMyReportee": false,
        "accountType": "AUTOFIN",
        "isFollowup": false,
        "sr_visit_req_stat": false,
        "branchCode": "KHO",
        "contactNumber": [
          {
            "primaryBorrowerContactNumberId": 34109,
            "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
            "contactNumber": "9461477447",
            "isMobileNo": null,
            "isMainContact": null,
            "createdDt": "2023-05-02T01:35:10.275+00:00",
            "updatedDt": "2023-05-02T01:35:10.275+00:00",
            "invalidContactNumber": false
          }
        ]
      }
        ]
      },
      {
        "address": "Ashram Road",
        "latitude": "23.044961495704094",
        "longitude": "72.57013786688204",
        "account": [
          {
            "firstName": "MISS. ZUBEDA",
            "entityName": "MISS. ZUBEDA",
            "isIndivdual": true,
            "clusterId": "60018141821",
            "loanAccountNumber": "9117127",
            "overdueDemand": 31900,
            "currentDemand": 0,
            "dueDate": "05 May 2024",
            "openingDPD": "0",
            "currentDPD": "11",
            "lastEMIDate": "05 Jun 2028",
            "isCCReferred": false,
            "accountStatus": "BD",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "AUTOFIN",
            "isFollowup": false,
            "sr_visit_req_stat": false,
            "branchCode": "MAM",
            "contactNumber": [
              {
                "primaryBorrowerContactNumberId": 47903,
                "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
                "contactNumber": "9461477447",
                "isMobileNo": null,
                "isMainContact": null,
                "createdDt": "2023-05-02T01:35:10.275+00:00",
                "updatedDt": "2023-05-02T01:35:10.275+00:00",
                "invalidContactNumber": false
              }
            ]
          }
        ]
      },
      {
        "address": "Iskon Cross Road",
        "latitude": "23.0273316623769",
        "longitude": "72.50848735863431",
        "account": [
          {
            "firstName": "Ram Gupta",
            "entityName": "Ram Gupta",
            "isIndivdual": true,
            "clusterId": "60000332779",
            "loanAccountNumber": "001000000322",
            "overdueDemand": 65463,
            "currentDemand": 0,
            "dueDate": "10 May 2024",
            "currentDPD": "72",
            "isCCReferred": false,
            "accountStatus": "HBC",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "FINNONE",
            "isFollowup": false,
            "sr_visit_req_stat": false,
            "branchCode": "BAN",
            "contactNumber": [
              {
                "primaryBorrowerContactNumberId": 209,
                "primaryBorrowerContactNumberType": "ALTERNATEMOBILENO",
                "contactNumber": "7025940353",
                "isMobileNo": null,
                "isMainContact": null,
                "createdDt": "2023-05-02T01:35:10.275+00:00",
                "updatedDt": "2023-05-02T01:35:10.275+00:00",
                "invalidContactNumber": false
              }
            ]
          }
        ]
      },
      {
        "address": "Gujarat University",
        "latitude": "23.03636755805894",
        "longitude": "72.54662590921163",
        "account": [
          {
            "firstName": "MR. NAVAL ANANT AMBULKAR",
            "entityName": "MR. NAVAL ANANT AMBULKAR",
            "isIndivdual": true,
            "clusterId": "60016650645",
            "loanAccountNumber": "8803154",
            "overdueDemand": 22650,
            "currentDemand": 0,
            "dueDate": "10 May 2024",
            "openingDPD": "51",
            "currentDPD": "67",
            "lastEMIDate": "10 Mar 2028",
            "isCCReferred": false,
            "accountStatus": "HBC",
            "isAllocatedUser": true,
            "isAllocatedToMyReportee": false,
            "accountType": "AUTOFIN",
            "isFollowup": false,
            "sr_visit_req_stat": false,
            "branchCode": "MRD",
            "contactNumber": [
              {
                "primaryBorrowerContactNumberId": 45527,
                "primaryBorrowerContactNumberType": "PRIMARYMOBILENO",
                "contactNumber": "9461477447",
                "isMobileNo": null,
                "isMainContact": null,
                "createdDt": "2023-05-02T01:35:10.275+00:00",
                "updatedDt": "2023-05-02T01:35:10.275+00:00",
                "invalidContactNumber": false
              }
            ]
          }
        ]
      }
    ]
  }
}''');

final srpWithNoDataAPIResponse = json.decode('{"status": "success"}');

final srpWithExceptionInResponse = json.decode('{"status": "success",}');

final failureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');
final timeoutFailureResponse = json.decode(
    '''{"status":"interceptor error","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');
final onlineCallResponse = json.decode(
    '''{"status":"success","data":{"message":"Call successfully placed","status":"success","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');

final callStatusResponse = json.decode(
    '''{"status":"success","data":{"message":"Knowlarity info","status":"COMPLETED","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');
final callStatusResponseNotConnected = json.decode(
    '''{"status":"success","data":{"message":"Knowlarity info","status":"Not Connected","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}

class MockNetworkConnectivityInfoWithNoInternet extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isInternetAvailable() async {
    return false;
  }
}

class MockSRPSuccessApi extends Mock implements SRPApi {
  @override
  Future<SRPResponseModel> getSRPDetails() {
    // TODO: implement getSRPDetails
    final value = SRPResponseModel.fromJson(srpSuccessAPIResponse);
    value.toJson();
    value.data?.toJson();
    value.data?.srpAccountDetails?.first.toJson();
    value.data?.srpAccountDetails?.first.srpAccountList?.first.toJson();
    return Future.value(value);
  }
}

class MockSRPFailureApi extends Mock implements SRPApi {
  @override
  Future<SRPResponseModel> getSRPDetails() {
    // TODO: implement getSRPDetails
    return Future.value(SRPResponseModel.fromJson(failureResponse));
  }
}

class MockSRPTimeoutFailureApi extends Mock implements SRPApi {
  @override
  Future<SRPResponseModel> getSRPDetails() {
    // TODO: implement getSRPDetails
    return Future.value(SRPResponseModel.fromJson(timeoutFailureResponse));
  }
}

class MockSRPNoDataApi extends Mock implements SRPApi {
  @override
  Future<SRPResponseModel> getSRPDetails() {
    // TODO: implement getSRPDetails
    return Future.value(SRPResponseModel.fromJson(srpWithNoDataAPIResponse));
  }
}

class MockSRPNoContactDataApi extends Mock implements SRPApi {
  @override
  Future<SRPResponseModel> getSRPDetails() {
    // TODO: implement getSRPDetails
    return Future.value(
        SRPResponseModel.fromJson(srpWithNoContactDataAPIResponse));
  }
}

class MockSRPSingleContactDataApi extends Mock implements SRPApi {
  @override
  Future<SRPResponseModel> getSRPDetails() {
    // TODO: implement getSRPDetails
    return Future.value(
        SRPResponseModel.fromJson(srpWithSingleContactDataAPIResponse));
  }
}

class MockSRPWithExceptionApi extends Mock implements SRPApi {
  @override
  Future<SRPResponseModel> getSRPDetails() {
    // TODO: implement getSRPDetails
    return Future.value(SRPResponseModel.fromJson(srpWithExceptionInResponse));
  }
}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

class MockLocationHelper extends Mock implements LocationHelper {
  @override
  Future<Position?> getCurrentPosition() async {
    return Future.value(Position(
      latitude: 23.055645,
      longitude: 72.596605,
      timestamp: DateTime.now(),
      accuracy: 0,
      altitude: 0,
      altitudeAccuracy: 0,
      heading: 0,
      headingAccuracy: 0,
      speed: 0,
      speedAccuracy: 0,
    ));
  }
}

class MockBuildContext extends Mock implements BuildContext {}

class MockSRPScreenActions extends Mock implements SRPScreenActions {
  @override
  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  Future<void> onAllocatedCardTap(SRPAccountsListEntity srpAccount) async {
    collectionGlobalNavigatorKey.currentState?.push(accountDetailsScreen);
  }

  @override
  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  @override
  Future<void> navigateToRecordPTP(String hpaNumber) async {}
}

/*class MockNavigatorObserver extends Mock implements NavigatorObserver {}*/

class MockCallStatusStartedApi extends Mock implements CallStatusApi {
  @override
  Future<CallStatusResponseModel> getCallStatus({String? callerId}) async {
    final CallStatusResponseModel response = CallStatusResponseModel(
        status: "success",
        data: CallStatusDetailsResponseModel(
            callId: "123456", message: "test", status: "STARTED"));
    return Future.value(response);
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

class MockCallStatusApi extends Mock implements CallStatusApi {
  @override
  Future<CallStatusResponseModel> getCallStatus({String? callerId}) async {
    final value = CallStatusResponseModel.fromJson(callStatusResponse);
    return Future.value(value);
  }
}

class MockCallStatusApiNotConnected extends Mock implements CallStatusApi {
  @override
  Future<CallStatusResponseModel> getCallStatus({String? callerId}) async {
    final value =
        CallStatusResponseModel.fromJson(callStatusResponseNotConnected);
    return Future.value(value);
  }
}

class MockCallStatusFailureApi extends Mock implements CallStatusApi {
  @override
  Future<CallStatusResponseModel> getCallStatus({String? callerId}) async {
    final value = CallStatusResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSource {
  @override
  Future<bool> updateAllocatedAccounts(
      {required String hpaNumber,
      int? contactNumberId,
      bool? invalidContactNumberStatus,
      int? addressId,
      bool? invalidAddressStatus,
      String? superVisorVisitStatus}) {
    return Future.value(true);
  }
}

class MockDirectionsRepository extends Mock implements DirectionsRepository {
  @override
  Future<Directions> get(
      {required AddressPoint origin,
      required AddressPoint destination,
      required String googleAPIKey,
      String? language,
      String? mode,
      String? transitMode}) {
    return Future.value(
        Directions(geocodedWaypoints: [], routes: [], status: ""));
  }
}
