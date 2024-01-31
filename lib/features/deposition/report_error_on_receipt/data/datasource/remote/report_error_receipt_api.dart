import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/report_error_receipt_response_model.dart";
import "../../model/report_error_request_model.dart";

part "report_error_receipt_api.g.dart";

@RestApi()
abstract class ReportErrReceiptApi {
  factory ReportErrReceiptApi(Dio dio) = _ReportErrReceiptApi;

  @POST("payment/markreceiptaserror")
  Future<ReportErrReceiptResponseModel> reportErrReceiptService(
      {@Body() required ReportErrRequestModel reportErrRequestModel});
}
