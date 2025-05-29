import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../model/receipt_pdf_response_model.dart";
part "receipt_pdf_api.g.dart";

@RestApi()
abstract class ReceiptPDFApi {
  factory ReceiptPDFApi(Dio dio) = _ReceiptPDFApi;

  @GET("receipting/v1/receipts/receipt-url/{receiptNo}")
  Future<ReceiptPDFResponseModel> fetchReceiptPDFData({
    @Path("receiptNo") required String receiptNo,
    @Query("sourceSystem") String sourceSystem = "DIGITAL_INSERT_DB",
  });
}
