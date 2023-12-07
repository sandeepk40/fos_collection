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
  late OutboundSyncEventDBSource _dbSource;

  PtpOutboundSyncEvent(
      {RecordPtpApi? recordPtpApi, OutboundSyncEventDBSource? dbSource}) {
    _recordPtpApi = recordPtpApi ?? RecordPtpApi(CollectionNetworkClient().dio);
    _dbSource = dbSource ?? OutboundSyncEventDBSourceImpl();
  }

  @override
  Future<void> execute({required String hpaNumber}) async {
    var ptpRecords = _dbSource.getPtpRecords(hpaNumber: hpaNumber);
    // check to if we can start ptp sync
    List<RecordPtpDB> pendingSyncPtpEvents =
        _checkPendingPtpSync(records: ptpRecords);

    for (var dbModel in pendingSyncPtpEvents) {
      // Database to entity model mapper
      var requestBody = RecordPtpRequestMapper.toJson(dbModel: dbModel);
      // Execute api
      final Result<dynamic> result =
          await _recordPtpRequest(recordPtpBody: requestBody);
      if (result is Success<RecordPtpResponseModel>) {
        // Success handling: delete record that had been successful synced.
        _dbSource.deletePtpRecord(dbModel: dbModel);
      } else if (result is Fail) {
        // Failure handling: make record with failure status and update error.
        dbModel.syncStatus = DbConstants.failed;
        dbModel.syncError = result.errorMessage;
        _dbSource.updatePtpRecord(dbModel: dbModel);
      }
    }
  }

  List<RecordPtpDB> _checkPendingPtpSync({required List<RecordPtpDB> records}) {
    List<RecordPtpDB> pendingRecords = [];
    for (var element in records) {
      if (element.syncStatus == "Created") {
        pendingRecords.add(element);
      }
    }
    return pendingRecords;
  }

  Future<Result<RecordPtpResponseModel>> _recordPtpRequest(
      {required Map<String, dynamic> recordPtpBody}) async {
    try {
      int? idempotentId;
      RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
          await _recordPtpApi.createRecordPtpUniqueIdempotentId(
              requestType: "disposition");
      switch (checkResponseStatus(
          idempotentIdResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          idempotentId = idempotentIdResponseModel.data?.idempotenetId ?? 0;
          break;
        case APIStatus.failure:
          return Result.failure(idempotentIdResponseModel.errorResponse);
      }
      // if (recordPtpEntity != null) {
      RecordPtpResponseModel response = await _recordPtpApi.recordPtp(
          idempotencyId: idempotentId, requestValues: recordPtpBody);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          List<String> messages = [];
          messages.add(response.recordPtpMomResponseData?.message ?? "");
          ErrorResponse errorResponse = ErrorResponse("", messages);
          return Result.failure(errorResponse);
      }
      // } else {
      //   return Result.failure(ErrorResponse("", [kPtpFailure]));
      // }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
