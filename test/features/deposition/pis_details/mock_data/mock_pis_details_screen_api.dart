import "dart:convert";

import "package:flutter/material.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/deposition/pis_details/data/datasource/remote/pis_details_api.dart";
import "package:fos_collection/features/deposition/pis_details/data/model/pis_details_response_model.dart";
import "package:fos_collection/features/deposition/pis_details/presentation/bloc/pis_details_state.dart";
import "package:fos_collection/features/deposition/pis_details/presentation/ui/pis_details_actions.dart";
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
