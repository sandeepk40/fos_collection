import "package:database/collection/data_sync/models/constants.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/record_ptp_db.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/error/network_error_helper.dart";
import "../../../../../core/utils/file_handler/file_handler.dart";
import "../../../../common/services/domain/repository/common_service_repository.dart";
import "../../../../disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../../disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "../../../../disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "../models/record_ptp_request_mapper.dart";
import "../../domain/repository/outbound_sync_event.dart";

class PtpOutboundSyncEventImpl implements PtpOutboundSyncEvent {
  late CommonServiceRepository commonServiceRepository;
  late RecordPtpApi recordPtpApi;
  late OutboundSyncEventDBSource dbSource;
  late FileHandler fileHandler;

  PtpOutboundSyncEventImpl({
    required this.recordPtpApi,
    required this.commonServiceRepository,
    required this.dbSource,
    required this.fileHandler,
  });

  @override
  Future<bool> execute({required String id}) async {
    var dbModel = dbSource.getPtpRecord(id: id);
    if (dbModel != null) {
      // Execute api
      int? idempotentId;
      final Result<dynamic> idResult = await _idempotentIdRequest();
      if (idResult is Success<int?>) {
        idempotentId = idResult.data;
      }
      if (idempotentId == null) {
        return false;
      }
      final Result result =
          await _recordPtpRequest(idempotentId: idempotentId, dbModel: dbModel);
      if (result is Success<RecordPtpResponseModel>) {
        // Success handling: delete record that had been successful synced.
        // _dbSource.deletePtpRecord(dbModel: dbModel);
        await dbSource.updateSyncEvent(
          id: id,
          syncStatus: OutboundSyncEventDBConstants.completed,
        );
        return true;
      } else if (result is Fail) {
        if (NetworkErrorHelper.isErrorFromBackend(result.errorCode)) {
          await dbSource.updateSyncEvent(
            id: id,
            syncStatus: OutboundSyncEventDBConstants.failed,
            syncError: result.errorMessage,
          );
        }
      }
    }
    return false;
  }

  Future<Result<int?>> _idempotentIdRequest() async {
    try {
      var httpResponse = await recordPtpApi.createRecordPtpUniqueIdempotentId(
          requestType: "disposition");
      RecordPtpIdempotentIdResponseModel responseModel = httpResponse.data;

      switch (checkResponseStatus(responseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(responseModel.data?.idempotenetId);
        case APIStatus.failure:
          if (NetworkErrorHelper.isErrorFromBackendAndApigee(
              responseModel.status)) {
            await commonServiceRepository.saveErrorApiDetailsIntoDB(
                response: httpResponse.response,
                page: ApiPageConstants.recordPtpPage);
          }
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  Future<Result<RecordPtpResponseModel>> _recordPtpRequest(
      {required int idempotentId, required RecordPtpDB dbModel}) async {
    // Database to entity model mapper
    var requestBody = await RecordPtpRequestMapper(fileHandler: fileHandler)
        .toJson(dbModel: dbModel);
    if (dbModel.isSupervisor ?? false) {
      // COL-247 as abm/acm user offline case need to be discuss
      requestBody.remove(RecordPtpRequestMapper.isSupervisor);
      requestBody.remove(RecordPtpRequestMapper.allowLinkedLoanDisposition);
    }
    try {
      var httpResponse = await recordPtpApi.recordPtp(
          idempotencyId: idempotentId, requestValues: requestBody);
      RecordPtpResponseModel responseModel = httpResponse.data;
      switch (checkResponseStatus(responseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(responseModel);
        case APIStatus.failure:
          if (NetworkErrorHelper.isErrorFromBackendAndApigee(
              responseModel.status)) {
            await commonServiceRepository.saveErrorApiDetailsIntoDB(
                requestBody: requestBody,
                response: httpResponse.response,
                page: ApiPageConstants.recordPtpPage);
          }
          return Result.failure(ErrorResponse(responseModel.status ?? "",
              responseModel.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
