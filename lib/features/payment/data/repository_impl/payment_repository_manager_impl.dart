import "dart:io";

import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/ptp_mom_master_data_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:database/master/master_database_connector.dart";
import "package:database/master/master_database_connector_impl.dart";
import "package:database/master/tables/bank_master.dart";
import "package:internet_connection_checker_plus/internet_connection_checker_plus.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";
import "package:storage/storage.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/error/network_error_helper.dart";
import "../../../../core/utils/file_handler/file_handler.dart";
import "../../../../core/utils/file_handler/file_system.dart";
import "../../../../network/network_service.dart";
import "../../../common/services/remote_config/remote_config_constants.dart";
import "../../../data_sync/inbound/data/repository_impl/record_ptp_master_data_repository_impl.dart";
import "../../../data_sync/inbound/domain/repository/ptp_mom_master_data_repository.dart";
import "../../../data_sync/outbound/domain/repository/isolate_outbound_sync_manager.dart";
import "../../../disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "../../../disposition/record_ptp/data/repository_impl/cloud_upload_repository_impl.dart";
import "../../../disposition/record_ptp/domain/repositories/cloud_upload_repository.dart";
import "../../domain/entities/collect_payment_entity.dart";
import "../../domain/repositories/payment_repository_manager.dart";
import "../datasource/remote/collect_payment_api.dart";
import "../model/collect_payment_req_model.dart";
import "../model/collect_payment_res_model.dart";
import "../../../../../core/utils/user_session_info.dart";
import "package:flutter/services.dart";
import "../../../../core/utils/date_time_helper.dart" as currentDate;

class PaymentRepositoryManagerImpl extends PaymentRepositoryManager {
  final NetworkConnectivityInfo networkInfo;
  late RecordPtpApi _recordPtpApi;
  late CollectPaymentApi _paymentApi;
  late MasterDatabaseConnector _masterDatabaseConnector;
  late PTPMOMMasterDataRepository masterDataRepository;
  late OutboundSyncEventDBSource _dataSource;
  late FileHandler _fileHandler;
  late AllocatedAccountSyncDBSource _accountSyncDb;
  late CloudUploadRepository _uploadRepository;
  final IsolateOutboundSyncManager _isolateOutboundSyncManager;
  late InternetConnection _internetConnection;

  PaymentRepositoryManagerImpl({
    required this.networkInfo,
    RecordPtpApi? recordPtpApi,
    CollectPaymentApi? paymentApi,
    MasterDatabaseConnector? masterDatabaseConnector,
    PTPMOMMasterDataRepository? masterDataRepository,
    OutboundSyncEventDBSource? dataSource,
    FileHandler? fileHandler,
    AllocatedAccountSyncDBSource? accountSyncDb,
    CloudUploadRepository? uploadRepository,
    InternetConnection? internetConnection,
    IsolateOutboundSyncManager? isolateOutboundSyncManager,
  }) : _isolateOutboundSyncManager =
            isolateOutboundSyncManager ?? IsolateOutboundSyncManager.shared {
    _recordPtpApi = recordPtpApi ?? RecordPtpApi(CollectionNetworkClient().dio);
    _paymentApi =
        paymentApi ?? CollectPaymentApi(CollectionNetworkClient().dio);
    _masterDatabaseConnector = masterDatabaseConnector ??
        MasterDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);

    this.masterDataRepository = masterDataRepository ??
        PTPMOMMasterDataRepositoryImpl(
            dataSource: PTPMOMMasterDataDBSourceImpl(
                buildNumber: databaseSchemaVersion));
    _dataSource = dataSource ??
        OutboundSyncEventDBSourceImpl(buildNumber: databaseSchemaVersion);
    _fileHandler = fileHandler ?? FileHandler(fileSystem: FileSystem());
    _accountSyncDb = accountSyncDb ??
        AllocatedAccountSyncDBSourceImpl(buildNumber: databaseSchemaVersion);
    _uploadRepository = uploadRepository ?? CloudUploadRepositoryImpl();
    _internetConnection = internetConnection ?? InternetConnection();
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
    try {
      Result receiptNumberResult = await masterDataRepository.getReceiptNumbers(
          accountType: collectionPaymentEntity
              .recordPtpEntity.allocatedAccountEntity?.accountType);
      if (receiptNumberResult is Success<String>) {
        collectionPaymentEntity.paymentReceiptNumber = receiptNumberResult.data;
      } else if (receiptNumberResult is Fail) {
        return Result.failure(ErrorResponse(receiptNumberResult.errorCode ?? "",
            [receiptNumberResult.errorMessage ?? ""]));
      }

      if (!(await _internetConnection.hasInternetAccess)) {
        return shouldCollectPaymentInOffline(
            paymentEntity: collectionPaymentEntity);
      }

      Result result = await _uploadRepository
          .uploadMediaToS3(collectionPaymentEntity.recordPtpEntity);
      if (result is Fail) {
        if (NetworkErrorHelper.isErrorFromFrontendAndApigee(result.errorCode)) {
          return await shouldCollectPaymentInOffline(
              paymentEntity: collectionPaymentEntity);
        }
        return Result.failure(
            ErrorResponse(result.errorCode ?? "", [result.errorMessage ?? ""]));
      }

      int? idempotentId;
      var idempotentIdResponse = await _recordPtpApi
          .createRecordPtpUniqueIdempotentId(requestType: "disposition");
      RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
          idempotentIdResponse.data;

      switch (checkResponseStatus(
          idempotentIdResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          idempotentId = idempotentIdResponseModel.data?.idempotenetId ?? 0;
          break;
        case APIStatus.failure:
          if (NetworkErrorHelper.isErrorFromFrontendAndApigee(
              idempotentIdResponseModel.status)) {
            return await shouldCollectPaymentInOffline(
                paymentEntity: collectionPaymentEntity);
          }
          return Result.failure(idempotentIdResponseModel.errorResponse);
      }

      var httpResponse = await _paymentApi.submitPayment(
          idempotencyId: idempotentId,
          requestValues:
              CollectPaymentRequestMapper.toJson(collectionPaymentEntity));
      CollectPaymentResponseModel response = httpResponse.data;
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          await masterDataRepository.updateReceiptNumbersAssigned(
              receiptNumber:
                  collectionPaymentEntity.paymentReceiptNumber ?? "");
          return Result.success(response);
        case APIStatus.failure:
          await masterDataRepository.updateReceiptNumbersAssigned(
              receiptNumber:
                  collectionPaymentEntity.paymentReceiptNumber ?? "");
          if (NetworkErrorHelper.isErrorFromFrontendAndApigee(
              response.status)) {
            return await shouldCollectPaymentInOffline(
                paymentEntity: collectionPaymentEntity);
          }
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  Future<Result<CollectPaymentResponseModel>> shouldCollectPaymentInOffline(
      {required CollectionPaymentEntity paymentEntity}) async {
    if (Platform.isIOS) {
      return Result.failure(ErrorResponse("", ["No Data Available"]));
    } else {
      return collectPaymentInOffline(paymentEntity: paymentEntity);
    }
  }

  Future<Result<CollectPaymentResponseModel>> collectPaymentInOffline(
      {required CollectionPaymentEntity paymentEntity}) async {
    CollectPaymentRequestMapper requestMapper =
        CollectPaymentRequestMapper(fileHandler: _fileHandler);
    var dbModel =
        await requestMapper.createCollectPayment(paymentEntity: paymentEntity);
    var receiptNo = dbModel.receiptNo;
    bool isRecordSaved = await _dataSource.addCollectPayment(dbModel: dbModel);
    if (!isRecordSaved) {
      return Result.failure(
          ErrorResponse("db error", ["can not able to save database record"]));
    }
    await _dataSource.updateReceiptNoToAssigned(receiptNo: receiptNo ?? "");

    var hpaNumber = dbModel.recordPtpDB?.hpaNumber;
    if (isRecordSaved &&
        hpaNumber != null &&
        hpaNumber.isNotEmpty &&
        receiptNo != null &&
        receiptNo.isNotEmpty) {
      AllocatedAccountDB? allocatedAccountDB =
          _accountSyncDb.findAllocatedAccount(hpaNumber);
      if (allocatedAccountDB != null) {
        var paymentHistoryDB =
            await requestMapper.createPaymentHistory(collectPayment: dbModel);
        paymentHistoryDB.isReceiptPrintable = false;
        await _accountSyncDb.addPaymentHistory(
            allocatedAccount: allocatedAccountDB,
            paymentHistoryDB: paymentHistoryDB);
      }
    }
    _isolateOutboundSyncManager.startOutboundSyncScheduler();
    const platform = MethodChannel("SMS_CHANNEL");

    Map<String, String> data = {};
    data["hpa_no"] = hpaNumber ?? "";
    data["receipt_no"] = paymentEntity.paymentReceiptNumber ?? "";
    data["amount"] = paymentEntity.totalTransactionAmount.toString();
    data["date"] = currentDate.DateTimeHelper.getCalendarDate(DateTime.now());
    data["sap_id"] = UserSessionInfo().userInfoEntity.empCode ?? "";
    data["public_key"] = await Storage.secureManager
        .getItem(key: RemoteConfigConstants.kDemonRSAKey);
    data["client_id"] = await Storage.secureManager
        .getItem(key: RemoteConfigConstants.kDemonClientId);
    data["client_secret"] = await Storage.secureManager
        .getItem(key: RemoteConfigConstants.kDemonClientSecret);
    data["smsNumber"] = (await Storage.secureManager
            .getItem(key: RemoteConfigConstants.kSmsNumber))
        .toString();

    platform.invokeMethod("sendSMS", data);

    return Result.success(CollectPaymentResponseModel(
        status: "success",
        data:
            CollectPaymentResponseData(message: kPaymentReciptGeneratedTitle)));
  }
}
