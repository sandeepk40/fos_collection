import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/cancel_pis_entity.dart";
import "../../domain/repositories/cancel_pis_repository.dart";
import "../datasource/remote/cancel_pay_in_slip_api.dart";
import "../model/cancel_pis_request_model.dart";
import "../model/cancel_pis_response_model.dart";

class CancelPISRepositoryImpl extends CancelPISRepository {
  late final NetworkConnectivityInfo _networkInfo;
  late final CancelPISApi _cancelPISApi;
  CancelPISRepositoryImpl(
      {NetworkConnectivityInfo? networkInfo, CancelPISApi? cancelPISApi}) {
    _cancelPISApi = cancelPISApi ?? CancelPISApi(CollectionNetworkClient().dio);
    _networkInfo = networkInfo ?? NetworkConnectivityInfo();
  }

  @override
  Future<Result<CancelPISEntity>> cancelPis(
      CancelPayInSlipRequestModel cancelPayInSlipRequestModel) async {
    if (await _networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      CancelPayInSlipResponseModel response =
          await _cancelPISApi.cancelPayInSlipService(
              cancelPayInSlipRequestModel: cancelPayInSlipRequestModel);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(CancelPISEntity(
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
