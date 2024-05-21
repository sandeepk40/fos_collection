import "package:dio/dio.dart";
import "package:retrofit/http.dart";
import "../../model/get_qr_data_request_model.dart";
import "../../model/get_qr_data_response.dart";
part "get_qr_data_api.g.dart";

@RestApi()
abstract class QRCodeDataApi {
  factory QRCodeDataApi(Dio dio) = _QRCodeDataApi;
  @POST("qrcode/encryption")
  Future<GetQRDataResponseModel> getQrData({
    @Body() required GetQRDataRequestModel requestBody,
  });
}
