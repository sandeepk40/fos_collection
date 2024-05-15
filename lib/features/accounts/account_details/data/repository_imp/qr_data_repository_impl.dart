import "package:network/repository/models/result.dart";
import "../../../../../network/network_service.dart";
import "../../domain/repositories/qr_data_repository.dart";
import "../datasource/remote/get_qr_data_api.dart";
import "../model/get_qr_data_response.dart";
import "../model/get_qr_data_request_model.dart";

class QrDataRepositoryImpl extends QrDataRepository {
  final QRCodeDataApi _qrCodeDataApi;
  QrDataRepositoryImpl({QRCodeDataApi? getCodeDataApi})
      : _qrCodeDataApi =
            getCodeDataApi ?? QRCodeDataApi(CollectionNetworkClient().dio);
  @override
  Future<Result<GetQRDataResponseModel>> fetchQrData(
      {required GetQRDataRequestModel getQRDataRequestModel}) async {
    try {
      GetQRDataResponseModel response =
          await _qrCodeDataApi.getQrData(requestBody: getQRDataRequestModel);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
