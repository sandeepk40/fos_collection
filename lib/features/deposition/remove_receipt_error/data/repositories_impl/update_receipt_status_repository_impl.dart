import "package:network/endpoints/common/error_response.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "package:network/utils/connectivity_info.dart";
import "../../domain/entities/update_receipts_status_entity.dart";
import "package:network/repository/models/result.dart";
import "../../domain/repositories/update_receipt_status_repository.dart";
import "../datasource/remote/update_receipt_status_api.dart";
import "../model/update_receipt_status_request_model.dart";
import "../model/update_receipt_status_response_model.dart";

class UpdateReceiptsStatusRepositoryImpl extends UpdateReceiptStatusRepository {
  late final NetworkConnectivityInfo _networkInfo;
  late final UpdateReceiptStatusApi _updateReceiptStatusApi;
  UpdateReceiptsStatusRepositoryImpl(
      {NetworkConnectivityInfo? networkInfo,
      UpdateReceiptStatusApi? updateReceiptStatusApi}) {
    _updateReceiptStatusApi = updateReceiptStatusApi ??
        UpdateReceiptStatusApi(CollectionNetworkClient().dio);
    _networkInfo = networkInfo ?? NetworkConnectivityInfo();
  }
  @override
  Future<Result<UpdateReceiptsStatusEntity>> updateReceiptsStatus(
      UpdateReceiptStatusRequestModel updateReceiptStatusRequestModel) async {
    if (await _networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      UpdateReceiptStatusResponseModel response =
          await _updateReceiptStatusApi.updateReceiptStatusApiService(
              updateReceiptStatusRequestModel: updateReceiptStatusRequestModel);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(UpdateReceiptsStatusEntity(
            status: response.status,
            message: response.data,
          ));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
