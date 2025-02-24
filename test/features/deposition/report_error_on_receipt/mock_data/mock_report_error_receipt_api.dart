import "dart:convert";
import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/datasource/remote/error_receipt_api.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/datasource/remote/get_rejected_receipts_api.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/datasource/remote/report_error_receipt_api.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/model/error_receipt_response_model.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/model/rejected_receipts_response_model.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/model/report_error_receipt_response_model.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/model/report_error_request_model.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/presentation/ui/report_error_on_receipt_actions.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";

import "../../../common/testable_widget_wrapper.dart";

final errReceiptSuccessResponse = json.decode('''
{
    "status": "success",
    "data": {
        "receiptNo": "5550000000123",
        "receiptAmount": 12344.0,
        "receiptDate": "2024-01-16T00:00:00",
        "customerName": "Jetha lal",
        "accountType": "AUTOFIN",
        "branch": "JNP",
        "paymentMode": "CASH",
        "hpaNo": "001111111111"
    }
}
''');

final errReceiptEmptyResponse = json.decode('''{
  "status": "SUCCESS",
  "data": null
}''');
final errReceiptFailureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

final rejectedReceiptsSuccessResponse = json.decode('''{
  "status": "success",
  "data": [
    {
      "loanAccountNumber": "7552900",
      "customerName": "MEYYAKUMARA",
      "paymentMode": "CASH",
      "receiptNo": "70000063503",
      "allocationUser": "100005728",
      "clusterId": "60015161162",
      "payInSlipNo": "2",
      "branch": "JNP",
      "accountType": "FINNONE",
      "handOverStatus": "REJECTED",
      "receiptAmount": 700,
      "receiptDate": "2024-02-14T00:00:00"
    },
    {
      "loanAccountNumber": "7552900",
      "customerName": "Ashvinee",
      "paymentMode": "CASH",
      "receiptNo": "70000063503",
      "allocationUser": "100005728",
      "clusterId": "60044161167",
      "payInSlipNo": "2",
      "branch": "JNP",
      "accountType": "FINNONE",
      "handOverStatus": "REJECTED",
      "receiptAmount": 700,
      "receiptDate": "2024-02-14T00:00:00"
    }
  ]
}''');

final rejectedReceiptsEmptyResponse = json.decode('''{
  "status": "SUCCESS",
  "data": null
}''');

final rejectedReceiptsFailureResponse = json.decode(
    '''{"status":"failure","data":null,"errorCode":"400","errorResponse":{"code":"400","messages":["Technical error occurred"]}}''');

class MockErrorReceiptSuccessApi extends Mock implements ErrorReceiptApi {
  @override
  Future<ErrorReceiptResponseModel> getErrorReceiptDetails() async {
    final value = ErrorReceiptResponseModel.fromJson(errReceiptSuccessResponse);
    return Future.value(value);
  }
}

class MockErrorReceiptEmptyResponseApi extends Mock implements ErrorReceiptApi {
  @override
  Future<ErrorReceiptResponseModel> getErrorReceiptDetails() async {
    final value = ErrorReceiptResponseModel.fromJson(errReceiptEmptyResponse);
    return Future.value(value);
  }
}

class MockErrorReceiptFailureApi extends Mock implements ErrorReceiptApi {
  @override
  Future<ErrorReceiptResponseModel> getErrorReceiptDetails() async {
    final value = ErrorReceiptResponseModel.fromJson(errReceiptFailureResponse);
    return Future.value(value);
  }
}

class MockRejectedReceiptsSuccessApi extends Mock
    implements RejectedReceiptsApi {
  @override
  Future<RejectedReceiptsResponseModel> getRejectedReceipts() async {
    final value =
        RejectedReceiptsResponseModel.fromJson(rejectedReceiptsSuccessResponse);
    return Future.value(value);
  }
}

class MockRejectedReceiptsEmptyResponseApi extends Mock
    implements RejectedReceiptsApi {
  @override
  Future<RejectedReceiptsResponseModel> getRejectedReceipts() async {
    final value =
        RejectedReceiptsResponseModel.fromJson(rejectedReceiptsEmptyResponse);
    return Future.value(value);
  }
}

class MockRejectedReceiptsFailureApi extends Mock
    implements RejectedReceiptsApi {
  @override
  Future<RejectedReceiptsResponseModel> getRejectedReceipts() async {
    final value =
        RejectedReceiptsResponseModel.fromJson(rejectedReceiptsFailureResponse);
    return Future.value(value);
  }
}

class MockReportErrReceiptSuccessApi extends Mock
    implements ReportErrReceiptApi {
  ReportErrRequestModel reportErrRequestModel =
      ReportErrRequestModel(receiptNo: ["5550000000123"]);
  @override
  Future<ReportErrReceiptResponseModel> reportErrReceiptService(
      {required ReportErrRequestModel reportErrRequestModel}) async {
    return Future.value(
      ReportErrReceiptResponseModel(
        status: "success",
        receiptData: [
          ReceiptData(
              receiptNo: "5550000000123",
              receiptDate: "2020-02-02T00:00:00",
              paymentMode: "Cash",
              accountType: "FINNONE",
              customerName: "Jetha lal",
              branch: "JNP",
              hpaNo: "LANAPPL00000183",
              receiptAmount: 9087.0,
              errorReportedDate: "24 Jan 2024",
              hasError: true)
        ],
      ),
    );
  }
}

class MockReportErrReceiptFailureApi extends Mock
    implements ReportErrReceiptApi {
  ReportErrRequestModel reportErrRequestModel =
      ReportErrRequestModel(receiptNo: ["5550000000123"]);
  @override
  Future<ReportErrReceiptResponseModel> reportErrReceiptService(
      {required ReportErrRequestModel reportErrRequestModel}) async {
    return Future.value(ReportErrReceiptResponseModel(
      status: "failure",
      receiptData: null,
      errorResponse: ErrorResponse("400", ["Technical error occurred"]),
    ));
  }
}

class MockReportErrReceiptActions extends Mock
    implements ReportErrOnReceiptActions {
  @override
  Future<void> onHelpDeskKebabMenuTap() async {
    collectionGlobalNavigatorKey.currentState?.push(raiseATicketScreen);
  }

  @override
  void onBackButtonTap() {
    collectionGlobalNavigatorKey.currentState?.pop();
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
