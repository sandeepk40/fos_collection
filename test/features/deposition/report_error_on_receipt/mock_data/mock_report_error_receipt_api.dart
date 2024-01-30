import "dart:convert";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/datasource/remote/error_receipt_api.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/datasource/remote/report_error_receipt_api.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/model/error_receipt_response_model.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/model/report_error_receipt_response_model.dart";
import "package:fos_collection/features/deposition/report_error_on_receipt/data/model/report_error_request_model.dart";
import "package:mocktail/mocktail.dart";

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

class MockReportErrReceiptSuccessApi extends Mock
    implements ReportErrReceiptApi {
  ReportErrRequestModel reportErrRequestModel =
      ReportErrRequestModel(receiptNo: "5550000000123");
  @override
  Future<ReportErrReceiptResponseModel> reportErrReceiptService(
      {required ReportErrRequestModel reportErrRequestModel}) async {
    return Future.value(ReportErrReceiptResponseModel(
        status: "success",
        receiptData: ReceiptData(
            receiptNo: "5550000000123",
            receiptDate: "2020-02-02T00:00:00",
            paymentMode: "Cash",
            accountType: "FINNONE",
            customerName: "Jetha lal",
            branch: "JNP",
            hpaNo: "LANAPPL00000183",
            receiptAmount: 9087.0,
            errorReportedDate: "24 Jan 2024",
            hasError: true)));
  }
}
