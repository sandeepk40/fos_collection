import "package:dio/dio.dart";
import "package:retrofit/dio.dart";
import "package:retrofit/http.dart";

import "../../model/record_print_request_model.dart";
import "../../model/record_print_response_model.dart";
part "record_payment_print_api.g.dart";

@RestApi()
abstract class RecordPrintApi {
  factory RecordPrintApi(Dio dio) = _RecordPrintApi;

  @POST("payment/recordprint")
  Future<HttpResponse<RecordPrintResponseModel>> recordPrint({
    @Body() required RecordPrintRequestModel recordPrintRequestModel,
  });
}
