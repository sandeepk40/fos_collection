import "package:network/repository/models/result.dart";
import "../../data/model/get_qr_data_request_model.dart";
import "../../data/model/get_qr_data_response.dart";

abstract class QrDataRepository {
  Future<Result<GetQRDataResponseModel>> fetchQrData(
      {required GetQRDataRequestModel getQRDataRequestModel});
}
