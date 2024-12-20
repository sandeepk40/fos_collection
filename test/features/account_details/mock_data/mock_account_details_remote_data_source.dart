import "dart:convert";

import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:flutter/material.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/accounts/account_details/data/datasource/remote/payment_history_api.dart";
import "package:fos_collection/features/accounts/account_details/data/model/account_details_response_model.dart";
import "package:fos_collection/features/accounts/account_details/data/model/payment_history_response_model.dart";
import "package:fos_collection/features/accounts/account_details/domain/entities/contact_address_entity.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/account_deatils_screen_actions.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/call_status_api.dart";
import "package:fos_collection/features/common/account/data/datasource/remote/online_call_api.dart";
import "package:fos_collection/features/common/account/data/model/call_status_resp_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_request_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_response_model.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../common/testable_widget_wrapper.dart";

final accountDetailsSuccessResponse = json.decode('''{
  "status": "success",
  "data": {
    "accountdetails": [
      {
        "loanAccountNumber": "9442496",
        "isPresettlementApproved": true,
        "isSettlementApproved" : true,
        "settlementvalidtill" : "12 Aug 2024",
        "vehicleDetails": {
          "serialNumber": null,
          "rcUpdated": false,
          "vehicleColour": null,
          "vehicleManufacturingYear": 2023
        },
        "primaryBorrower": {
          "contactAddress": [
            {
              "addressLine1": "HNO 4-71-20_1519MEDIPALLI BRANCH POST OFFICEOPPOSITE GG GARDENSHARITHA VANAM COLONY, CHENGICHERLACHENGICHERLA  OG GHATKESAR TLKTELANGANA500098",
              "type": "PERMANENT",
              "addressValid": true
            },
            {
              "addressLine1": "HNO 4-71-20_1519MEDIPALLI BRANCH POST OFFICEOPPOSITE GG GARDENSHARITHA VANAM COLONY, CHENGICHERLACHENGICHERLA  OG GHATKESAR TLKTELANGANA500098",
              "addressLine2": "addres2",
              "city": "city",
              "state": "state",
              "type": "OFFICE",
              "addressValid": true
            }
          ],
          "contactNumber": [
            {
              "phoneNumber": "9705926466",
              "type": "PRIMARYMOBILENO",
              "invalidContactNumber": true
            },
            {
              "type": "ALTERNATEMOBILENO",
              "phoneNumber": "",
              "invalidContactNumber": true
            }
          ],
          "representativeName": "DASARI   KAVITHA YADIREDDY METTU null",
          "representativeDesignation": "agent",
          "entityName": "",
          "constitution": "",
          "representativeEmail": "",
          "isIndividual": false,
          "clusterId": ""
        },
        "coborrowers": [
          {
            "firstName": "MALLA REDDY   DASARI",
            "contactNumber": [
             
            ],
            "contactAddress": [
              {
                "addressLine1": "BILAULI HAZRATPUR FATEHPUR HAZRATPURHAZRATPUR BRANCH POST OFFICEBARA BANKI HAZRATPURFATEHPUR  NP FATEHPUR TLKUTTAR PRADESH225305",
                "addressLine2": "addres2",
                "city": "city",
                "state": "state",
                "type": "CURRENT",
                "addressValid": false
              },
              {
                "type": "PERMANENT",
                "addressValid": false
              },
              {
                "type": "CURRENT",
                "addressValid": false
              },
              {
                "addressLine1": "BILAULI HAZRATPUR FATEHPUR HAZRATPURHAZRATPUR BRANCH POST OFFICEBARA BANKI HAZRATPURFATEHPUR  NP FATEHPUR TLKUTTAR PRADESH225305",
                "type": "PERMANENT",
                "addressValid": false
              }
            ]
          }
        ],
        "guarantors": [
          {
            "firstName": "MALLA REDDY   DASARI",
            "contactNumber": [
             
            ],
            "contactAddress": [
              {
                "type": "CURRENT",
                "addressValid": false
              },
              {
                "type": "CURRENT",
                "addressValid": false
              },
              {
                "type": "PERMANENT",
                "addressValid": false
              },
              {
                "type": "PERMANENT",
                "addressValid": false
              },
              {
                "type": "PERMANENT",
                "addressValid": false
              }
            ]
          }
        ],
        "bureau": {
          "bureauAsOnDate": null,
          "offusLastPaymentDate": null,
          "offusLastPaymentAmount": null,
          "offusDefaultDate": null,
          "offusDefaultDPD": null,
          "productType": null,
          "writtenoff": null,
          "suitfiledandWilfulDefaulter": null,
          "bureauAddress": [
           
          ],
          "bureauContactDetails": [
           
          ]
        },
        "loanBankAccount":{
          "nachstatus":"Inactive"
        },
        "loanDetails": {
          "loanAccountNumber": "9442496",
          "lineOfBusiness": "POCL",
          "contractType": "New",
          "loanDate": "01 Apr 2021",
          "loanAmount": 500000,
          "noOfInstallments": 60,
          "frequency": "Monthly",
          "installmentAmout": 0,
          "nextInstallmentAmout": 12000,
          "nextInstallmentDate": "22 Apr 2022",
          "futureSOH": 40000,
          "contractStatus": "BD",
          "openingDPD": "openingDPD",
          "currentDPD": "currentDPD",
          "peakAgeing": 10,
          "amountCollectedTillDate": 15000,
          "noOfInstallmentsPaid": 14,
          "totalOverdue": 2000,
          "chequeReturnCharges": 500,
          "aic": 65.00,
          "repoStatus" : "R",
          "legalCharges": 2000,
          "vehicleReleaseCharges": 4000,
          "cashHandlingCharges": 50000,
          "npaCategory": "NBD",
          "disposalLossDate": "31 Dec 2021",
          "deliquencyString": "1~2~0~3~0~1",
          "collectionPropensity": "High Risk",
          "dueDay": "05 Oct 2022",
          "dueDate": "05 Oct 2022",
          "instalmentType": "Equated",
          "amountFinanced": 500000,
          "loanTenure": 60,
          "loanRate": "12",
          "legalInitiated": true,
          "nachStatus" : "Active",
          "legalInitiatedDate": "23 May 2023",
          "repossessionDate" : "16 Jun 2024",
          "repaymentSchedules": [
            {
              "installmentNo": 1,
              "installmentDate": "25 Oct 2022",
              "installmentAmount": 1001
            }
          ]
        },
        "linkedLoans": [
          {
            "businessLine": "POCL",
            "noOfAccounts": 2,
            "npcBdDl": 0,
            "amountOverdue": 7866
          },
          {
            "businessLine": "FES",
            "noOfAccounts": 1,
            "npcBdDl": 1,
            "amountOverdue": 87665
          },
          {
            "businessLine": "BLM",
            "noOfAccounts": 2,
            "npcBdDl": 0,
            "amountOverdue": 123
          }
        ]
      }
    ]
  }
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

final paymentHistorySuccessResponse = json.decode(
    '''{"status":"success","data":[{"hpaNo":"1234","natchStatus":"Active","paymentHistory":[{"paymentId":46,"receiptNo":"65565675","amount":8000000.0,"mode":"DD","date":"2023-09-05","mobileNumber":"65565675"},{"paymentId":13,"receiptNo":"65565675","amount":69900.0,"mode":"DD","date":"2023-09-05","mobileNumber":"65565675"},{"paymentId":1144,"receiptNo":"65565675","amount":69900.0,"mode":"CASH","date":"2022-12-06","mobileNumber":"65565675"},{"paymentId":9,"receiptNo":"65565675","amount":7467.0,"mode":"CASH","date":"2020-12-10","mobileNumber":"65565675"}]}]}''');

final onlineCallResponse = json.decode(
    '''{"status":"success","data":{"message":"Call successfully placed","status":"success","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');

final callStatusResponse = json.decode(
    '''{"status":"success","data":{"message":"Knowlarity info","status":"COMPLETED","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');
final callStatusResponseNotConnected = json.decode(
    '''{"status":"success","data":{"message":"Knowlarity info","status":"Not Connected","call_id":"501b9e18-33fc-4bbc-a92b-443bd2ca4cad"}}''');

class MockAccountDetailsApi extends Mock implements AccountDetailsApi {
  @override
  Future<AccountDetailsResponseModel> fetchAccountDetails(
      {String? hpaNumber}) async {
    final value =
        AccountDetailsResponseModel.fromJson(accountDetailsSuccessResponse);
    return Future.value(value);
  }
}

class MockAccountDetailsFailureApi extends Mock implements AccountDetailsApi {
  @override
  Future<AccountDetailsResponseModel> fetchAccountDetails(
      {String? hpaNumber}) async {
    final value = AccountDetailsResponseModel.fromJson(failureResponse);
    return Future.value(value);
  }
}

class MockPaymentHistoryApi extends Mock implements PaymentHistoryApi {
  @override
  Future<PaymentHistoryResponseModel> fetchPaymentHistory(
      {String? hpaNumber, String? agentBranchCode}) async {
    final value =
        PaymentHistoryResponseModel.fromJson(paymentHistorySuccessResponse);
    return Future.value(value);
  }
}

class MockPaymentHistoryFailureApi extends Mock implements PaymentHistoryApi {
  @override
  Future<PaymentHistoryResponseModel> fetchPaymentHistory(
      {String? hpaNumber, String? agentBranchCode}) async {
    final value = PaymentHistoryResponseModel.fromJson(failureResponse);
    return Future.value(value);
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

class MockAccountDetailsActions extends Mock
    implements AccountDetailsScreenActions {
  @override
  Future<void>? recordPTPButtonTapped(
      {required BuildContext context,
      required String hpaNumber,
      required bool allocatedToCurrentUser,
      required List<ContactNumberEntity> listContactNumber,
      required String customerEmail}) {
    collectionGlobalNavigatorKey.currentState?.push(accountDetailsScreen);
  }

  @override
  Future<void>? collectPaymentButtonTapped(
      {required BuildContext context,
      required String hpaNumber,
      required bool allocatedToCurrentUser,
      required bool isCollectPaymentStatus}) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (_) => Container()));
  }

  @override
  Future<void>? paymentLinkButtonTapped(
      {required BuildContext context,
      required String hpaNumber,
      required bool allocatedToCurrentUser,
      required bool isSendPaymentLinkStatus}) {
    collectionGlobalNavigatorKey.currentState
        ?.push(MaterialPageRoute(builder: (_) => Container()));
  }

  @override
  Future<void> navigateToRecordPTP(String hpaNumber) async {
    //return nothing
  }

  @override
  Future<void> navigateToSelectBankAccountScreen(
      {required double installmentAmount,
      required List<ContactNumberEntity> listContactNumber,
      required List<ContactAddressEntity> listContactAddresses,
      required Map<String, String> borrowerCoBorrowersMap,
      required String hpaNumber,
      required bool isIndividual}) async {}
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

List<ContactNumberEntity> getContactNumbers() {
  List<ContactNumberEntity> contactNumberList = [
    ContactNumberEntity(
        type: "PRIMARYMOBILENO",
        id: 3,
        isInvalidContactNumber: false,
        phoneNumber: "1234567890",
        isMobileNo: false),
    ContactNumberEntity(
        type: "ALTERNATEMOBILENO",
        id: 4,
        isInvalidContactNumber: false,
        phoneNumber: "1234567890",
        isMobileNo: false)
  ];

  return contactNumberList;
}
