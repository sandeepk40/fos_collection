import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../network/network_service.dart";
import "../../../record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "../../../record_ptp/data/model/record_ptp_response_model.dart";
import "../datasource/outbound_sync_event_db_source_impl.dart";
import "../models/record_ptp_db.dart";
import "../models/record_ptp_request_mapper.dart";
import "outbound_sync_event.dart";

class PtpOutboundSyncEvent implements OutboundSyncEvent {
  late RecordPtpApi _recordPtpApi;
  late OutboundSyncEventDBSourceImpl _dbSource;

  PtpOutboundSyncEvent(
      {RecordPtpApi? recordPtpApi, OutboundSyncEventDBSourceImpl? dbSource}) {
    _recordPtpApi = recordPtpApi ?? RecordPtpApi(CollectionNetworkClient().dio);
    _dbSource = dbSource ?? OutboundSyncEventDBSourceImpl();
  }

  @override
  Future<void> execute({required String id}) async {
    var dbModel = _dbSource.getPtpRecord(id: id);
    if (dbModel != null) {
      // Execute api
      int? idempotentId;
      final Result<dynamic> idResult = await _idempotentIdRequest();
      if (idResult is Success<int?>) {
        idempotentId = idResult.data;
      }
      if (idempotentId == null) {
        return;
      }
      final Result result =
          await _recordPtpRequest(idempotentId: idempotentId, dbModel: dbModel);
      if (result is Success<RecordPtpResponseModel>) {
        // Success handling: delete record that had been successful synced.
        // _dbSource.deletePtpRecord(dbModel: dbModel);
        _dbSource.updateSyncEvent(
          id: id,
          syncStatus: DatabaseConstants.completed,
          syncError: result.data.recordPtpMomResponseData?.message,
        );
      } else if (result is Fail) {
        if (result.errorCode == "error") {
          // should be "error", not "interceptor error"
          _dbSource.updateSyncEvent(
            id: id,
            syncStatus: DatabaseConstants.failed,
            syncError: result.errorMessage,
          );
        }
      }
    }
  }

  Future<Result<int?>> _idempotentIdRequest() async {
    try {
      RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
          await _recordPtpApi.createRecordPtpUniqueIdempotentId(
              requestType: "disposition");
      switch (checkResponseStatus(
          idempotentIdResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(idempotentIdResponseModel.data?.idempotenetId);
        case APIStatus.failure:
          return Result.failure(idempotentIdResponseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  Future<Result<RecordPtpResponseModel>> _recordPtpRequest(
      {required int idempotentId, required RecordPtpDB dbModel}) async {
    // Database to entity model mapper
    var requestBody = RecordPtpRequestMapper.toJson(dbModel: dbModel);
    try {
      RecordPtpResponseModel response = await _recordPtpApi.recordPtp(
          idempotencyId: idempotentId, requestValues: requestBody);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          List<String> messages = [];
          messages.add(response.recordPtpMomResponseData?.message ?? "");
          ErrorResponse errorResponse =
              ErrorResponse(response.status ?? "", messages);
          return Result.failure(errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
