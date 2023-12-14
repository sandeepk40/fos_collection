import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/utils/file_handler.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../../network/network_service.dart";
import "../../../payment/data/datasource/remote/collect_payment_api.dart";
import "../../../payment/data/model/collect_payment_req_model.dart";
import "../../../payment/data/model/collect_payment_res_model.dart";
import "../../../record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "../../domain/repository/ptp_mom_master_data_repository.dart";
import "../datasource/outbound_sync_event_db_source_impl.dart";
import "../../domain/repository/outbound_sync_event.dart";
import "../models/collect_payment_db.dart";
import "record_ptp_master_data_repository_impl.dart";

class PaymentOutboundSyncEventImpl implements PaymentOutboundSyncEvent {
  late PTPMOMMasterDataRepository _masterRepository;
  late RecordPtpApi _recordPtpApi;
  late CollectPaymentApi _paymentApi;
  late OutboundSyncEventDBSource dbSource;
  late FileHandler _fileHandler;

  PaymentOutboundSyncEventImpl({
    PTPMOMMasterDataRepository? masterRepository,
    RecordPtpApi? recordPtpApi,
    CollectPaymentApi? paymentApi,
    required this.dbSource,
    FileHandler? fileHandler,
  }) {
    _masterRepository = masterRepository ?? PTPMOMMasterDataRepositoryImpl();
    _recordPtpApi = recordPtpApi ?? RecordPtpApi(CollectionNetworkClient().dio);
    _paymentApi = paymentApi ??
        CollectPaymentApi(
            DioHelper.getDioClientMockoon()); //CollectionNetworkClient().dio
    _fileHandler = fileHandler ?? FileHandler(fileSystem: FileSystem());
  }

  @override
  Future<void> execute({required String id}) async {
    // await Future.delayed(const Duration(seconds: 5));
    var dbModel = dbSource.getPaymentRecord(id: id);
    if (dbModel != null) {
      // Execute api
      int? idempotentId;
      final Result idResult = await _idempotentIdRequest();
      if (idResult is Success<int?>) {
        idempotentId = idResult.data;
      }
      if (idempotentId == null) {
        return;
      }

      String? receiptNo;
      final Result receiptNoResult = await _masterRepository.getReceiptNumber();
      if (receiptNoResult is Success<String>) {
        receiptNo = receiptNoResult.data;
      }
      if (receiptNo == null || receiptNo.isEmpty) {
        return;
      }

      final Result result = await _collectPayment(
          idempotentId: idempotentId, receiptNo: receiptNo, dbModel: dbModel);
      if (result is Success<CollectPaymentResponseModel>) {
        // Success handling: delete record that had been successful synced.
        // _dbSource.deletePtpRecord(dbModel: dbModel);
        dbSource.updateSyncEvent(
          id: id,
          syncStatus: DatabaseConstants.completed,
        );
        dbSource.updateReceiptNoToAssigned(receiptNo: receiptNo);
      } else if (result is Fail) {
        if (result.errorCode == "error") {
          // should be "error", not "interceptor error"
          dbSource.updateSyncEvent(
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

  Future<Result<CollectPaymentResponseModel>> _collectPayment({
    required int idempotentId,
    required String receiptNo,
    required CollectPaymentDB dbModel,
  }) async {
    // Database to entity model mapper
    var requestBody =
        await CollectPaymentRequestMapper(fileHandler: _fileHandler)
            .toJsonFromOffline(dbModel: dbModel, receiptNo: receiptNo);
    try {
      CollectPaymentResponseModel response = await _paymentApi.submitPayment(
          idempotencyId: idempotentId, requestValues: requestBody);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          List<String> messages = [];
          messages.add(response.data?.message ?? "");
          ErrorResponse errorResponse =
              ErrorResponse(response.status ?? "", messages);
          return Result.failure(errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
