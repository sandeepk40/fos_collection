import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/utils/file_handler.dart";
import "../../../../../network/network_service.dart";
import "../../../../disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../../disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "../../../../disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "../datasource/outbound_sync_event_db_source_impl.dart";
import "../models/record_ptp_db.dart";
import "../models/record_ptp_request_mapper.dart";
import "../../domain/repository/outbound_sync_event.dart";

class PtpOutboundSyncEventImpl implements PtpOutboundSyncEvent {
  late RecordPtpApi _recordPtpApi;
  late OutboundSyncEventDBSource dbSource;
  late FileHandler _fileHandler;

  PtpOutboundSyncEventImpl(
      {RecordPtpApi? recordPtpApi, required this.dbSource, FileHandler? fileHandler}) {
    _recordPtpApi = recordPtpApi ?? RecordPtpApi(CollectionNetworkClient().dio);
    _fileHandler = fileHandler ?? FileHandler(fileSystem: FileSystem());
  }

  @override
  Future<void> execute({required String id}) async {
    // await Future.delayed(const Duration(seconds: 5));
    var dbModel = dbSource.getPtpRecord(id: id);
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
        await dbSource.updateSyncEvent(
          id: id,
          syncStatus: DatabaseConstants.completed,
        );
      } else if (result is Fail) {
        if (result.errorCode == "error") {
          // should be "error", not "interceptor error" or "ERROR"
          await dbSource.updateSyncEvent(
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
    var requestBody = await RecordPtpRequestMapper(fileHandler: _fileHandler).toJson(dbModel: dbModel);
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
