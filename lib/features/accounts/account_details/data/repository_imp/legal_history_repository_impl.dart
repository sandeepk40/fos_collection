import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/repositories/legal_history_repository.dart";
import "../datasource/remote/legal_history_api.dart";
import "../model/legal_history_request_model.dart";
import "../model/legal_history_response_model.dart" as response;

class LegalHistoryRepositoryImpl extends LegalHistoryRepository {
  final NetworkConnectivityInfo networkInfo;
  late final LegalHistoryApi _legalHistoryApi;
  LegalHistoryRepositoryImpl({
    required this.networkInfo,
    required LegalHistoryApi? legalHistoryApi,
  }) {
    _legalHistoryApi =
        legalHistoryApi ?? LegalHistoryApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<response.LegalHistoryResult>> getLegalHistory(
      {LegalHistoryRequestModel? legalHistoryRequestModel}) async {
    if (!await networkInfo.isInternetAvailable()) {
      return Result.failure(ErrorResponse(kFail, []));
    }
    try {
      response.LegalHistoryResponseModel responseModel =
          await _legalHistoryApi.getLegalHistory(
              hpaNumber: legalHistoryRequestModel?.hpaNumber ?? "",
              containerKey: legalHistoryRequestModel?.containerKey ?? "",
              docSubType: legalHistoryRequestModel?.docSubType ?? "");
      switch (checkResponseStatus(responseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          if (responseModel.data != null &&
              responseModel.data?.result != null) {
            return Result.success(responseModel.data!.result!);
          } else {
            return Result.failure(
                ErrorResponse(kFail, [kDocumentNotAvailableMsg]));
          }
        case APIStatus.failure:
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
