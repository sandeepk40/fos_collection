import "package:database/collection/data_sync/models/constants.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/collect_payment_db.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/error/network_error_helper.dart";
import "../../../../../core/utils/file_handler/file_handler.dart";
import "../../../../common/services/domain/repository/common_service_repository.dart";
import "../../../../disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../../disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "../../../../payment/data/datasource/remote/collect_payment_api.dart";
import "../../../../payment/data/model/collect_payment_req_model.dart";
import "../../../../payment/data/model/collect_payment_res_model.dart";
import "../../domain/repository/outbound_sync_event.dart";

class PaymentOutboundSyncEventImpl implements PaymentOutboundSyncEvent {
  late CommonServiceRepository commonServiceRepository;
  late RecordPtpApi recordPtpApi;
  late CollectPaymentApi paymentApi;
  late OutboundSyncEventDBSource dbSource;
  late FileHandler fileHandler;

  PaymentOutboundSyncEventImpl({
    required this.commonServiceRepository,
    required this.recordPtpApi,
    required this.paymentApi,
    required this.dbSource,
    required this.fileHandler,
  });

  @override
  Future<bool> execute({required String id}) async {
    // await Future.delayed(const Duration(seconds: 5));
    var dbModel = dbSource.getCollectPayment(id: id);
    if (dbModel != null) {
      // Execute api
      int? idempotentId;
      final Result idResult = await _idempotentIdRequest();
      if (idResult is Success<int?>) {
        idempotentId = idResult.data;
      }
      if (idempotentId == null) {
        return false;
      }

      // String? receiptNo;
      // final Result receiptNoResult = await masterRepository.getReceiptNumbers(
      //     accountType: dbModel.loanAccountType);
      // if (receiptNoResult is Success<String>) {
      //   receiptNo = receiptNoResult.data;
      // }
      // if (receiptNo == null || receiptNo.isEmpty) {
      //   return;
      // }

      final Result result = await _collectPayment(
          idempotentId: idempotentId,
          dbModel: dbModel); //, receiptNo: receiptNo
      if (result is Success<CollectPaymentResponseModel>) {
        // Success handling: delete record that had been successful synced.
        // _dbSource.deletePtpRecord(dbModel: dbModel);
        await dbSource.updateSyncEvent(
          id: id,
          syncStatus: OutboundSyncEventDBConstants.completed,
        );
        // await dbSource.updateReceiptNoToAssigned(
        //     receiptNo: dbModel.receiptNo ?? "");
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
                page: ApiPageConstants.collectPaymentPage);
          }
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  Future<Result<CollectPaymentResponseModel>> _collectPayment({
    required int idempotentId,
    // required String receiptNo,
    required CollectPaymentDB dbModel,
  }) async {
    // Database to entity model mapper
    var requestBody =
        await CollectPaymentRequestMapper(fileHandler: fileHandler)
            .toJsonFromOffline(dbModel: dbModel); //, receiptNo: receiptNo
    try {
      var httpResponse = await paymentApi.submitPayment(
          idempotencyId: idempotentId, requestValues: requestBody);
      CollectPaymentResponseModel responseModel = httpResponse.data;
      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(responseModel);
        case APIStatus.failure:
          if (NetworkErrorHelper.isErrorFromBackendAndApigee(
              responseModel.status)) {
            await commonServiceRepository.saveErrorApiDetailsIntoDB(
                requestBody: requestBody,
                response: httpResponse.response,
                page: ApiPageConstants.collectPaymentPage);
          }
          return Result.failure(ErrorResponse(responseModel.status,
              responseModel.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
