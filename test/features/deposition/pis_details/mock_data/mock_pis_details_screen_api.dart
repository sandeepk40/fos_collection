import "dart:convert";

import "package:flutter/material.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/deposition/pis_details/data/datasource/remote/pis_details_api.dart";
import "package:fos_collection/features/deposition/pis_details/data/model/pis_details_response_model.dart";
import "package:fos_collection/features/deposition/pis_details/presentation/bloc/pis_details_state.dart";
import "package:fos_collection/features/deposition/pis_details/presentation/ui/pis_details_actions.dart";
import "package:fos_collection/features/deposition/rectify_pis/short_excess_amount/data/datasource/remote/rectify_pis_api.dart";
import "package:fos_collection/features/deposition/rectify_pis/short_excess_amount/data/model/rectify_pis_response_model.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/domain/entities/view_pay_in_slip_entity.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";

final pisDetailsCreatedResponse = json.decode('''{
  "status": "success",
  "data": {
    "payInSlipNo": "10000563220240102135905",
    "status": "CREATED",
    "totalAmount": 0.0,
    "pisCreationDate": "2024-01-02",
    "placeOfDeposit": "BRANCH",
    "branch":"",
    "paymentMode":"DD",
    "receiptDetails": [
      {
        "receiptNo": "70000008532",
        "hpaNo": "7096729",
        "receiptAmount": 2000,
        "receiptDate": "2024-01-02",
        "customerName": "MEENA SETHI",
        "branch": "",
        "accountType": "AUTOFIN",
        "status":"CREATED"
      }
    ]
  }
}
''');
final pisDetailsPendingStatusResponse = json.decode('''{
  "status": "success",
  "data": {
    "payInSlipNo": "10000563220240102135905",
    "status": "PENDING",
    "totalAmount": 0.0,
    "pisCreationDate": "2024-01-02",
    "placeOfDeposit": BANK,
    "branch":null,
    "paymentMode": null,
    "receiptDetails": [
      {
        "receiptNo": "70000008532",
        "hpaNo": "7096729",
        "receiptAmount": 2000,
        "receiptDate": "2024-01-02",
        "customerName": "MEENA SETHI",
        "branch": null,
        "accountType": "AUTOFIN",
        "status":"PENDING"
      }
    ],
      "bankDetailsWithAckSlip": [
    {
      "bankName": "HDFC - HD2312434",
      "bankCode": "1222",
      "tcCode": "54fd",
      "acknowledgementSlip": "dasdfasdfsa",
      "acknowledgementSlipName":"imgName"
    },
   
  ]
  }
}
''');

final pisDetailsCompletedStatusResponse = json.decode('''{
  "status": "success",
  "data": {
    "payInSlipNo": "10000563220240102135905",
    "status": "COMPLETED",
    "totalAmount": 0.0,
    "pisCreationDate": "2024-01-02",
    "placeOfDeposit": "BANK",
    "branch":null,
    "paymentMode": "CASH",
 
    "receiptDetails": [
      {
        "receiptNo": "70000008532",
        "hpaNo": "7096729",
        "receiptAmount": 2000,
        "receiptDate": "2024-01-02",
        "customerName": "MEENA SETHI",
        "branch": null,
        "accountType": "AUTOFIN",
        "status":"COMPLETED"
      }
    ],
    "bankDetailsWithAckSlip": [
    {
      "bankName": "HDFC - HD2312434",
      "bankCode": "1222",
      "tcCode": "54fd",
      "acknowledgementSlip": "dasdfasdfsa",
      "acknowledgementSlipName":"imgName"
    },
   
  ]
  }
}
''');

final pisDetailsRejectedStatusResponse = json.decode('''{
  "status": "success",
  "data": {
    "payInSlipNo": "10000563220240102135905",
    "status": "REJECTED",
    "totalAmount": 0.0,
    "pisCreationDate": "2024-01-02",
    "placeOfDeposit": null,
    "branch":null,
    "paymentMode": "CASH",
    "receiptDetails": [
      {
        "receiptNo": "70000008532",
        "hpaNo": "7096729",
        "receiptAmount": 2000,
        "receiptDate": "2024-01-02",
        "customerName": "MEENA SETHI",
        "branch": null,
        "accountType": "AUTOFIN",
        "status":"REJECTED"
      }
    ],
    "bankDetailsWithAckSlip": [
    {
      "bankName": "HDFC - HD2312434",
      "bankCode": "1222",
      "tcCode": "54fd",
      "acknowledgementSlip": "dasdfasdfsa",
      "acknowledgementSlipName":"imgName"
    },
   
  ]
  }
}
''');

final pisDetailsFailureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

final rectifyPisSuccessResponse = json.decode('''
{
  "status": "success",
  "data": {
    "unBatchedPayments": {
      "cash": [],
      "totalCashAmount": 0.0,
      "totalCashReceipts": 0,
      "cashOnline": [],
      "totalOnlineCashAmount": 0.0,
      "totalOnlineCashReceipts": 0,
      "cashOffline": [],
      "totalOfflineCashAmount": 0.0,
      "totalOfflineCashReceipts": 0,
      "cheque": [],
      "totalChequeAmount": 0.0,
      "totalChequeReceipts": 0,
      "dd": [],
      "totalDDAmount": 0.0,
      "totalDDReceipts": 0
    },
    "pisDetails": [
      {
        "payInSlipNo": "F-100005825010624105607",
        "status": "REJECTED",
        "totalAmount": 0.0,
        "totalReceipts": 0,
        "pisCreationDate": "2024-06-01T05:26:07.64985",
        "placeOfDeposit": "Bank",
        "paymentMode": "CASH",
        "reason": "short amount submitted",
        "reasonType": "SHORT_AMOUNT_SUBMITTED",
        "ackSlips": [
          {
            "acknowledgementSlip": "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",
            "ackName": "FOS_DMS-fb94381a-3f3c-44c2-bf44-c4c23966755c-20240601110809",
            "ackIndex": "5829169"
          }
        ],
        "tcCode": "PNB",
        "branchCode": "1087",
        "branchName": "PUNJAB NATIONAL BANK-C/C 178"
      },
      {
        "payInSlipNo": "F-100005825030624135148",
        "status": "REJECTED",
        "totalAmount": 5408.0,
        "totalReceipts": 2,
        "pisCreationDate": "2024-06-03T08:21:49.51352",
        "placeOfDeposit": "bank",
        "paymentMode": "CASH",
        "reason": "excess amount submitted",
        "reasonType": "EXCESS_AMOUNT_SUBMITTED",
        "receiptDetails": [
          {
            "receiptNo": "5000000024802",
            "hpaNo": "001000000008",
            "receiptAmount": 3408,
            "receiptDate": "2024-06-03T13:31:30.193466",
            "customerName": "HANSRAJ SINGH",
            "branch": "MER",
            "status": "PENDING",
            "accountType": "FINNONE"
          },
          {
            "receiptNo": "5000000024626",
            "hpaNo": "001000000008",
            "receiptAmount": 2000,
            "receiptDate": "2024-06-03T12:49:06.794501",
            "customerName": "HANSRAJ SINGH",
            "branch": "MER",
            "status": "PENDING",
            "accountType": "FINNONE"
          }
        ],
        "isCashCollectedOffline": false
      }
    ]
  }
}
''');

final rectifyPisFailureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

ViewPayInSlipEntity viewPayInSlipDataEntity = ViewPayInSlipEntity(
  payInSlipNo: "3456",
  status: "completed",
  statusType: ViewPayInSlipType.completed,
  statusColor: Colors.green,
);

class MockPISDetailsSuccessApi extends Mock implements PISDetailsApi {
  @override
  Future<PISDetailsResponseModel> getPISDetails({String? payInSlipNo}) async {
    final value = PISDetailsResponseModel.fromJson(pisDetailsCreatedResponse);
    return Future.value(value);
  }
}

class MockRectifyPisSuccessApi extends Mock implements RectifyPisApi {
  @override
  Future<RectifyPisResponseModel> getRectifiedPisDetails({
    String? pisNo,
    String? accountType,
    String? paymentMode,
    String? reason,
    String? reasonType,
  }) async {
    final value = RectifyPisResponseModel.fromJson(rectifyPisSuccessResponse);
    return Future.value(value);
  }
}

class MockPISDetailsSuccessWithPendingStatusApi extends Mock
    implements PISDetailsApi {
  @override
  Future<PISDetailsResponseModel> getPISDetails({String? payInSlipNo}) async {
    final value =
        PISDetailsResponseModel.fromJson(pisDetailsPendingStatusResponse);
    return Future.value(value);
  }
}

class MockPISDetailsSuccessWithCompletedStatusApi extends Mock
    implements PISDetailsApi {
  @override
  Future<PISDetailsResponseModel> getPISDetails({String? payInSlipNo}) async {
    final value =
        PISDetailsResponseModel.fromJson(pisDetailsCompletedStatusResponse);
    return Future.value(value);
  }
}

class MockPISDetailsSuccessWithRejectedStatusApi extends Mock
    implements PISDetailsApi {
  @override
  Future<PISDetailsResponseModel> getPISDetails({String? payInSlipNo}) async {
    final value =
        PISDetailsResponseModel.fromJson(pisDetailsRejectedStatusResponse);
    return Future.value(value);
  }
}

class MockPISDetailsFailureApi extends Mock implements PISDetailsApi {
  @override
  Future<PISDetailsResponseModel> getPISDetails({String? payInSlipNo}) async {
    final value = PISDetailsResponseModel.fromJson(pisDetailsFailureResponse);
    return Future.value(value);
  }
}

class MockRectifyPisFailureApi extends Mock implements RectifyPisApi {
  @override
  Future<RectifyPisResponseModel> getRectifiedPisDetails({
    String? pisNo,
    String? accountType,
    String? paymentMode,
    String? reason,
    String? reasonType,
  }) async {
    final value = RectifyPisResponseModel.fromJson(rectifyPisFailureResponse);
    return Future.value(value);
  }
}

class MockPISDetailsActions extends Mock implements PISDetailsActions {
  @override
  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  Future<void> onDepositPayInSlipTap(
      BuildContext context, PISDetailsState state) async {
    collectionGlobalNavigatorKey.currentState?.push(bankBranchDepositionScreen);
  }
}
