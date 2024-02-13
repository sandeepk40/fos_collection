import "dart:convert";

import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/deposition/cancel_pay_in_slip/data/datasource/remote/cancel_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/cancel_pay_in_slip/data/model/cancel_pis_request_model.dart";
import "package:fos_collection/features/deposition/cancel_pay_in_slip/data/model/cancel_pis_response_model.dart";
import "package:fos_collection/features/deposition/cancel_pay_in_slip/presentation/ui/cancel_pay_in_slip_actions.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/data/datasource/remote/view_pay_in_slip_api.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/data/model/view_pay_in_slip_resp_model.dart";
import "package:fos_collection/features/deposition/view_pay_in_slip/domain/entities/view_pay_in_slip_entity.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";

final viewPayInListSuccessResponse = json.decode('''{
  "status": "success",
  "data": {
    "payInSlips": [
      {
        "payInSlipNo": "10000576320240117135757",
        "status": "CREATED",
        "totalAmount": 50000,
        "pisCreationDate": "2024-01-04",
        "pisUpdatedDate": "2024-01-07",
        "placeOfDeposit": "",
        "reason": ""
      },
      {
        "payInSlipNo": "76738889423937600",
        "status": "PENDING",
        "totalAmount": 75000,
        "pisCreationDate": "2024-03-24",
        "pisUpdatedDate": "2024-04-01",
        "placeOfDeposit": "HDFC - CA - 002323223",
        "reason": "Pay-in slip & bank acknowledgement slip amount mismatch"
      },
      {
        "payInSlipNo": "10000576320240104080433",
        "status": "REJECTED",
        "totalAmount": 5000,
        "pisCreationDate": "2023-01-04",
        "pisUpdatedDate": "2023-01-07",
        "placeOfDeposit": "HDFC - CA - 002323232",
        "reason": "Pay-in slip & bank acknowledgement slip amount mismatch"
      },
      {
        "payInSlipNo": "76738889423938654",
        "status": "PENDING",
        "totalAmount": 99000,
        "pisCreationDate": "2023-01-05",
        "pisUpdatedDate": "2023-01-15",
        "placeOfDeposit": "UCO - CA - 002323243",
        "reason": ""
      }
    ]
  }
}''');

final viewPayInListFailureResponse =
    json.decode('{"status": "failure", "data":{}}');

class MockCancelPayInSlipActions extends Mock
    implements CancelPayInSlipActions {
  @override
  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  void onBackButtonTap({bool reloadPage = false}) {
    collectionGlobalNavigatorKey.currentState?.pop();
  }

  @override
  Future<void> onPayInSlipCardTap(
      ViewPayInSlipEntity viewPayInSlipEntity) async {
    collectionGlobalNavigatorKey.currentState?.push(pisDetailScreen);
  }
}

class MockViewPayInSlipSuccessApi extends Mock implements ViewPayInSlipApi {
  @override
  Future<ViewPayInSlipRespModel> fetchViewPayInSlips() {
    final value = ViewPayInSlipRespModel.fromJson(viewPayInListSuccessResponse);
    return Future.value(value);
  }
}

class MockCancelPISSuccessApi extends Mock implements CancelPISApi {
  CancelPayInSlipRequestModel cancelPayInSlipRequestModel =
      CancelPayInSlipRequestModel(pisNumbers: ["123456", "123465"]);
  @override
  Future<CancelPayInSlipResponseModel> cancelPayInSlipService(
      {required CancelPayInSlipRequestModel cancelPayInSlipRequestModel}) {
    return Future.value(CancelPayInSlipResponseModel(
        status: "success", data: "Pay-in slip generated successfully"));
  }
}

class MockCancelPISFailureApi extends Mock implements CancelPISApi {
  CancelPayInSlipRequestModel cancelPayInSlipRequestModel =
      CancelPayInSlipRequestModel(pisNumbers: ["123456", "123465"]);
  @override
  Future<CancelPayInSlipResponseModel> cancelPayInSlipService(
      {required CancelPayInSlipRequestModel cancelPayInSlipRequestModel}) {
    return Future.value(
        CancelPayInSlipResponseModel(status: "failure", data: ""));
  }
}

class MockViewPayInSlipFailureApi extends Mock implements ViewPayInSlipApi {
  @override
  Future<ViewPayInSlipRespModel> fetchViewPayInSlips() {
    final value = ViewPayInSlipRespModel.fromJson(viewPayInListFailureResponse);
    return Future.value(value);
  }
}
