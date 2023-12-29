
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../network/network_service.dart";
import "../../domain/entities/call_status_entity.dart";
import "../../domain/repositories/call_status_repository.dart";
import "../datasource/remote/call_status_api.dart";
import "../model/call_status_resp_model.dart";

class CallStatusRepositoryImpl extends CallStatusRepository {
  final NetworkConnectivityInfo networkInfo;
   late CallStatusApi callStatusApi;

  CallStatusRepositoryImpl(
      {required this.networkInfo, CallStatusApi? callStatusInfoApi}) {
    callStatusApi =
        callStatusInfoApi ?? CallStatusApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<OnlineCallStatusModel>> requestCheckStatusCall(
      String? callerId) async {
    if (await networkInfo.isConnected() == false) {
      return Result.success(OnlineCallStatusModel());
    }
    try {
      OnlineCallStatusModel response =
      await _callStatusCallApi.requestCheckStatusCall(callerId);
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          return Result.failure(ErrorResponse(
              response.errorResponse?.code ?? "",
              response.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<CallStatusEntity>> getCallStatus({String? callerId}) async{
    try {
      CallStatusResponseModel response =
          await callStatusApi.getCallStatus(callerId);
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          CallStatusEntity callStatusEntity = CallStatusEntity();
          //TODO- Build entity
          callStatusEntity.status = response.data.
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