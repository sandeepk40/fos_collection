import "package:fos_collection/features/common/account/data/datasource/remote/online_call_api.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_request_model.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_response_model.dart";
import "package:fos_collection/features/common/account/domain/repositories/online_call_repository.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../network/network_service.dart";

class OnlineCallRepositoryImpl extends OnlineCallRepository {
  final NetworkConnectivityInfo networkInfo;
  late final OnlineCallApi _onlineCallApi;

  OnlineCallRepositoryImpl(
      {required this.networkInfo, required OnlineCallApi? onlineCallApi}) {
    _onlineCallApi =
        onlineCallApi ?? OnlineCallApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<OnlineCallResponseModel>> requestOnlineCall(
      {String? customerNumber, String? agentNumber}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.success(OnlineCallResponseModel());
    }
    try {
      /*LeadsDatabaseConnector databaseConnector =
          LeadsDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);
      var list = databaseConnector.queryAllLeads();

      /// TODO Fetch Agent number from API and change this value
      var agentNumber = list.isNotEmpty ? list.first.mobileNumber : "";*/
      final OnlineCallRequestModel requestModel = OnlineCallRequestModel(
        agent_number:
            agentNumber!.length == 10 ? "+91$agentNumber" : agentNumber,
        customer_number: customerNumber?.length == 10
            ? "+91${customerNumber ?? ""}"
            : customerNumber ?? "",
      );
      OnlineCallResponseModel response = await _onlineCallApi.requestOnlineCall(
          onlineCallRequestModel: requestModel);
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          return Result.failure(
              ErrorResponse(response.errorCode ?? "", response.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
