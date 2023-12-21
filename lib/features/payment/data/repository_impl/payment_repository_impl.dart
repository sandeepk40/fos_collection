import "package:database/master/master_database_connector.dart";
import "package:database/master/master_database_connector_impl.dart";
import "package:database/master/tables/bank_master.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/file_handler.dart";
import "../../../../core/utils/network_helper.dart";
import "../../../../network/network_service.dart";
import "../../../account_details/data/datasource/remote/account_details_api.dart";
import "package:network/repository/models/result.dart";
import "../../../allocated_accountsync/data/datasource/outbound_sync_event_db_source_impl.dart";
import "../../../allocated_accountsync/data/datasource/ptp_mom_master_data_api.dart";
import "../../../allocated_accountsync/data/datasource/ptp_mom_master_data_db_source_impl.dart";
import "../../../allocated_accountsync/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "../../../allocated_accountsync/domain/repository/ptp_mom_master_data_repository.dart";
import "../../../record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "../../domain/entities/collect_payment_entity.dart";
import "../../domain/entities/payment_hpa_search_entity.dart";
import "../../domain/repositories/payment_repository.dart";
import "../datasource/remote/collect_payment_api.dart";
import "../model/collect_payment_req_model.dart";
import "../model/collect_payment_res_model.dart";
import "../model/receipt_number_res_model.dart";

class PaymentRepositoryImpl extends PaymentRepository {
  final NetworkConnectivityInfo networkInfo;
  late RecordPtpApi _recordPtpApi;
  late CollectPaymentApi _paymentApi;
  late MasterDatabaseConnector _masterDatabaseConnector;
  late PTPMOMMasterDataRepository masterDataRepository;
  late OutboundSyncEventDBSource _dataSource;
  late FileHandler _fileHandler;

  PaymentRepositoryImpl({
    required this.networkInfo,
    RecordPtpApi? recordPtpApi,
    CollectPaymentApi? paymentApi,
    MasterDatabaseConnector? masterDatabaseConnector,
    PTPMOMMasterDataRepository? masterDataRepository,
    OutboundSyncEventDBSource? dataSource,
    FileHandler? fileHandler,
  }) {
    _recordPtpApi = recordPtpApi ?? RecordPtpApi(CollectionNetworkClient().dio);
    _paymentApi = paymentApi ?? CollectPaymentApi(DioHelper.getDioClient());
    _masterDatabaseConnector = masterDatabaseConnector ??
        MasterDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);

    this.masterDataRepository = masterDataRepository ??
        PTPMOMMasterDataRepositoryImpl(
            dataSource: PTPMOMMasterDataDBSourceImpl());
    _dataSource = dataSource ?? OutboundSyncEventDBSourceImpl();
    _fileHandler = fileHandler ?? FileHandler(fileSystem: FileSystem());
  }

  @override
  Future<Result<PaymentHpaSearchEntity>> searchHpaNumber(
      {String? hpaNumber}) async {
    return Result.apiFailure(ErrorResponse("", []));
  }

  @override
  Future<BankMasterDB?> getBankInBankMasterDb(String searchString) async {
    try {
      return _masterDatabaseConnector.queryBankInBankMaster(
          neftCode: searchString);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<Result<CollectPaymentResponseModel>> submitCollectPayment(
      CollectionPaymentEntity collectionPaymentEntity) async {
    if (await networkInfo.isConnected() == false) {
      // return collectPaymentInOffline(paymentEntity: collectionPaymentEntity);
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      Result receiptNumberResult = await masterDataRepository
          .getReceiptNumbers(
              accountType: collectionPaymentEntity
                  .recordPtpEntity.hpaNumberEntity?.accountType);
      if (receiptNumberResult is Success<String>) {
        collectionPaymentEntity.paymentReceiptNumber = receiptNumberResult.data;
      } else if (receiptNumberResult is Fail) {
        return Result.failure(ErrorResponse(receiptNumberResult.errorCode ?? "",
            [receiptNumberResult.errorMessage ?? ""]));
      }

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

      CollectPaymentResponseModel response = await _paymentApi.submitPayment(
          idempotencyId: idempotentId,
          requestValues:
              CollectPaymentRequestMapper.toJson(collectionPaymentEntity));
      switch (checkResponseStatus(response.status.toLowerCase() ?? "")) {
        case APIStatus.success:
          await masterDataRepository.updateReceiptNumbersAssigned(
              receiptNumber:
                  collectionPaymentEntity.paymentReceiptNumber ?? "");
          return Result.success(response);
        case APIStatus.failure:
          // if (response.status != "error") {
          //   return collectPaymentInOffline(
          //       paymentEntity: collectionPaymentEntity);
          // }
          List<String> messages = [];
          messages.add(response.data?.message ?? "");
          ErrorResponse errorResponse = ErrorResponse("", messages);
          return Result.failure(errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  // Future<Result<CollectPaymentResponseModel>> collectPaymentInOffline(
  //     {required CollectionPaymentEntity paymentEntity}) async {
  //   var dbModel = await CollectPaymentRequestMapper(fileHandler: _fileHandler)
  //       .createCollectPayment(paymentEntity: paymentEntity);
  //   await _dataSource.addCollectPayment(dbModel: dbModel);
  //   return Result.success(CollectPaymentResponseModel(
  //       status: "success",
  //       data:
  //           CollectPaymentResponseData(message: kPaymentReciptGeneratedTitle)));
  // }
}
