import "dart:convert";

import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/deposition/remove_receipt_error/data/datasource/remote/get_error_receipts_api.dart";
import "package:fos_collection/features/deposition/remove_receipt_error/data/datasource/remote/update_receipt_status_api.dart";
import "package:fos_collection/features/deposition/remove_receipt_error/data/model/get_error_receipts_response_model.dart";
import "package:fos_collection/features/deposition/remove_receipt_error/data/model/update_receipt_status_request_model.dart";
import "package:fos_collection/features/deposition/remove_receipt_error/data/model/update_receipt_status_response_model.dart";
import "package:fos_collection/features/deposition/remove_receipt_error/presentation/ui/remove_error_receipts_actions.dart";
import "package:mocktail/mocktail.dart";

import "../../../common/testable_widget_wrapper.dart";

final getErrorReceiptsSuccessResponse = json.decode('''{
  "status": "success",
  "data": {
    "cash": [
      {
        "receiptNo": "55500000001235",
        "receiptDate": "2024-03-11T00:00:00",
        "customerName": "Jetha lal",
        "accountType": "FINNONE",
        "branch": "JNP",
        "paymentMode": "CASH",
        "hpaNo": "LANAPPL00000183",
        "receiptAmount": 300
      },
      {
        "receiptNo": "55500000001235",
        "receiptDate": "2024-03-11T00:00:00",
        "customerName": "Jetha lal",
        "accountType": "FINNONE",
        "branch": "JNP",
        "paymentMode": "CASH",
        "hpaNo": "LANAPPL00000183",
        "receiptAmount": 300
      }
    ],
    "dd": [
      {
        "receiptNo": "55500000001236",
        "receiptDate": "2024-03-11T00:00:00",
        "customerName": "Jetha lal",
        "accountType": "FINNONE",
        "branch": "JNP",
        "paymentMode": "DD",
        "hpaNo": "LANAPPL00000183",
        "receiptAmount": 300
      }
    ],
    "cheque": [
      {
        "receiptNo": "55500000001237",
        "receiptDate": "2024-03-11T00:00:00",
        "customerName": "Jetha lal",
        "accountType": "FINNONE",
        "branch": "JNP",
        "paymentMode": "CHEQUE",
        "hpaNo": "LANAPPL00000183",
        "receiptAmount": 300
      },
      {
        "receiptNo": "55500000001237",
        "receiptDate": "2024-03-11T00:00:00",
        "customerName": "Jetha lal",
        "accountType": "FINNONE",
        "branch": "JNP",
        "paymentMode": "CHEQUE",
        "hpaNo": "LANAPPL00000183",
        "receiptAmount": 300
      }
    ]
  }
}''');

final getErrorReceiptsFailureResponse =
    json.decode('{"status": "failure", "data":{}}');

class MockRemoveErrorReceiptsActions extends Mock
    implements RemoveErrorReceiptsActions {
  @override
  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  void onBackButtonTap({bool reloadPage = false}) {
    collectionGlobalNavigatorKey.currentState?.pop();
  }
}

class MockGetErrorReceiptsSuccessApi extends Mock
    implements GetErrorReceiptsApi {
  @override
  Future<GetErrorReceiptsResponseModel> getErrorReceiptsService() {
    final value =
        GetErrorReceiptsResponseModel.fromJson(getErrorReceiptsSuccessResponse);
    return Future.value(value);
  }
}

class MockUpdateReceiptStatusSuccessApi extends Mock
    implements UpdateReceiptStatusApi {
  UpdateReceiptStatusRequestModel updateReceiptStatusRequestModel =
      UpdateReceiptStatusRequestModel(receiptIds: ["001023456", "823465"]);
  @override
  Future<UpdateReceiptStatusResponseModel> updateReceiptStatusApiService(
      {required UpdateReceiptStatusRequestModel
          updateReceiptStatusRequestModel}) {
    return Future.value(UpdateReceiptStatusResponseModel(
        status: "success", data: "Receipts status updated successfully"));
  }
}

class MockUpdateReceiptStatusFailureApi extends Mock
    implements UpdateReceiptStatusApi {
  UpdateReceiptStatusRequestModel updateReceiptStatusRequestModel =
      UpdateReceiptStatusRequestModel(receiptIds: ["001023456", "823465"]);
  @override
  Future<UpdateReceiptStatusResponseModel> updateReceiptStatusApiService(
      {required UpdateReceiptStatusRequestModel
          updateReceiptStatusRequestModel}) {
    return Future.value(
        UpdateReceiptStatusResponseModel(status: "failure", data: ""));
  }
}

class MockGetErrorReceiptsFailureApi extends Mock
    implements GetErrorReceiptsApi {
  @override
  Future<GetErrorReceiptsResponseModel> getErrorReceiptsService() {
    final value =
        GetErrorReceiptsResponseModel.fromJson(getErrorReceiptsFailureResponse);
    return Future.value(value);
  }
}
