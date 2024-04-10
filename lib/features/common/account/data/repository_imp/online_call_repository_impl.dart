import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/call_status_entity.dart";
import "../../domain/repositories/online_call_repository.dart";
import "../datasource/remote/online_call_api.dart";
import "../model/online_call_model/online_call_request_model.dart";
import "../model/online_call_model/online_call_response_model.dart";

class OnlineCallRepositoryImpl extends OnlineCallRepository {
  final NetworkConnectivityInfo networkInfo;
  late final OnlineCallApi _onlineCallApi;

  OnlineCallRepositoryImpl(
      {required this.networkInfo, required OnlineCallApi? onlineCallApi}) {
    _onlineCallApi =
        onlineCallApi ?? OnlineCallApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<CallStatusEntity>> requestOnlineCall(
      {String? customerNumber, String? agentNumber}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      final OnlineCallRequestModel requestModel = OnlineCallRequestModel(
        agentNumber:
            agentNumber!.length == 10 ? "+91$agentNumber" : agentNumber,
        customerNumber: customerNumber?.length == 10
            ? "+91${customerNumber ?? ""}"
            : customerNumber ?? "",
      );
      OnlineCallResponseModel response = await _onlineCallApi.requestOnlineCall(
          onlineCallRequestModel: requestModel);
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          CallStatusEntity callStatusEntity = CallStatusEntity();
          callStatusEntity.status = response.data?.status;
          callStatusEntity.message = response.data?.message;
          callStatusEntity.callId = response.data?.callId;
          return Result.success(callStatusEntity);
        case APIStatus.failure:
          return Result.failure(ErrorResponse(
              response.errorResponse?.code ?? "",
              response.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
