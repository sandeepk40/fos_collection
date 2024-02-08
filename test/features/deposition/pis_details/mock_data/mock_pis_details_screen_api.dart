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
    "placeOfDeposit": null,
    "branch":null,
    "paymentMode": null,
    "imgSlip": null,
    "imgSlipName": null,
    "receiptDetails": [
      {
        "receiptNo": "70000008532",
        "hpaNo": "7096729",
        "receiptAmount": 2000,
        "receiptDate": "2024-01-02",
        "customerName": "MEENA SETHI",
        "branch": null,
        "accountType": "AUTOFIN"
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
    "placeOfDeposit": null,
    "branch":null,
    "paymentMode": null,
    "imgSlip": null,
    "imgSlipName": null,
    "receiptDetails": [
      {
        "receiptNo": "70000008532",
        "hpaNo": "7096729",
        "receiptAmount": 2000,
        "receiptDate": "2024-01-02",
        "customerName": "MEENA SETHI",
        "branch": null,
        "accountType": "AUTOFIN"
      }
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
