import "package:dio/dio.dart";
import "package:retrofit/http.dart";

import "../../model/update_receipt_status_request_model.dart";
import "../../model/update_receipt_status_response_model.dart";
part "update_receipt_status_api.g.dart";

@RestApi()
abstract class UpdateReceiptStatusApi {
  factory UpdateReceiptStatusApi(Dio dio) = _UpdateReceiptStatusApi;

  @POST("payment/update-receipt-status")
  Future<UpdateReceiptStatusResponseModel> updateReceiptStatusApiService(
      {@Body()
          required UpdateReceiptStatusRequestModel
              updateReceiptStatusRequestModel});
}
