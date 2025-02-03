import "dart:convert";

import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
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

class MockAllocatedAccountSyncDBSource implements AllocatedAccountSyncDBSource {
  @override
  Future<bool> addPaymentHistory(
      {required AllocatedAccountDB allocatedAccount,
      required PaymentHistoryDB paymentHistoryDB}) {
    // TODO: implement addPaymentHistory
    return Future.value(true);
  }

    @override
  Future<bool> isAllocationAvailable({required String hpaNumber}) {
    return Future.value(true);
  }

  @override
  Future<bool> clearAllocatedAccountsOldThan(DateTime date) {
    // TODO: implement clearAllocatedAccountsOldThan
    throw UnimplementedError();
  }

  @override
  void close() {
    // TODO: implement close
  }

  @override
  AllocatedAccountDB? findAllocatedAccount(String hpaNumber) {
    // TODO: implement findAllocatedAccount
    return AllocatedAccountDB("1234567", DateTime.now());
  }

  @override
  List<AllocatedAccountDB> getAllocatedAccounts(String query,
      [List<Object?> args = const []]) {
    // TODO: implement getAllocatedAccounts
    throw UnimplementedError();
  }

  @override
  List<AllocatedAccountDB> getAllocatedAccountsForCalenderDate(
      DateTime calendarDate) {
    // TODO: implement getAllocatedAccountsForCalenderDate
    throw UnimplementedError();
  }

  @override
  List<String> getHPANumbersWithNoPaymentHistory() {
    // TODO: implement getHPANumbersWithNoPaymentHistory
    throw UnimplementedError();
  }

  @override
  Future<bool> storeAllocatedAccounts(List<AllocatedAccountDB> accounts) {
    // TODO: implement storeAllocatedAccounts
    throw UnimplementedError();
  }

  @override
  Future<bool> updateAllocatedAccounts(
      {required String hpaNumber,
      int? contactNumberId,
      bool? invalidContactNumberStatus,
      int? addressId,
      bool? invalidAddressStatus,
      String? superVisorVisitStatus}) {
    // TODO: implement updateAllocatedAccounts
    return Future.value(true);
  }

  @override
  Future<bool> updatePaymentHistory(PaymentHistoryDataDB paymentHistoryData) {
    // TODO: implement updatePaymentHistory
    throw UnimplementedError();
  }

  @override
  Future<bool> updateReceiptsPrintableFlag(
      {required bool receiptNoFlag, required String receiptNo}) {
    // TODO: implement updateReceiptsPrintableFlag
    throw UnimplementedError();
  }

  @override
  Future<bool> updatePaymentReceiptStatus(
      {required String hpaNumber,
      required bool hasError,
      required String receiptNo}) {
    // TODO: implement updatePaymentReceiptStatus
    return Future.value(true);
  }

  @override
  Future<bool> addAddressAllocatedAccount(
      {required String hpaNumber,
      required List<ContactAddressListDB> contactAddressListDB}) {
    // TODO: implement addAddressAllocatedAccount
    throw UnimplementedError();
  }

  @override
  int getLinkedLoanCountFromAllocatedAccountDB(String hpaNo, String clusterId) {
    // TODO: implement getLinkedLoanCountFromAllocatedAccountDB
    throw UnimplementedError();
  }

  @override
  Future<bool> addContactNumber(
      {required String hpaNumber,
      required ContactNumberListDB contactNumberListDB}) {
    // TODO: implement addContactNumber
    throw UnimplementedError();
  }

  @override
  Future<Map<String, dynamic>> storeAllocatedAccountsNew(
      List<AllocatedAccountDB> accounts) {
    // TODO: implement storeAllocatedAccountsNew
    throw UnimplementedError();
  }

  @override
  void setLogs({required Function(String p1)? logs}) {
    // TODO: implement setLogs
  }

  @override
  Future<List<int?>> getContactNumber({required String hpaNumber}) {
    // TODO: implement getContactNumber
    throw UnimplementedError();
  }

  @override
  Future<ContactNumberListDB?> getContactNumberById(
      {required String hpaNumber, required int contactId}) {
    // TODO: implement getContactNumberById
    throw UnimplementedError();
  }

  @override
  Future<bool> updateContactNumber(
      {required String hpaNumber,
      required int contactNumberId,
      required ContactNumberListDB updatedContact}) {
    // TODO: implement updateContactNumber
    throw UnimplementedError();
  }
}
