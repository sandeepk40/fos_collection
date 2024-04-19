import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:database/collection/data_sync/tables/collect_payment_db.dart";
import "package:database/master/master_database_connector.dart";
import "package:database/master/master_database_connector_impl.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/error/network_error_helper.dart";
import "../../../../../core/utils/file_handler/file_handler.dart";
import "../../../../../core/utils/file_handler/file_system.dart";
import "../../../../../network/network_service.dart";
import "../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../common/master_config.dart";
import "../../../../data_sync/outbound/data/models/record_ptp_request_mapper.dart";
import "../../../../data_sync/outbound/domain/repository/isolate_outbound_sync_manager.dart";
import "../../domain/entities/consumed_limit_entity.dart";
import "../../domain/entities/customer_traceable_entity.dart";
import "../../domain/entities/linked_loan_account_details_entity.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../domain/entities/supervisor_visit_entity.dart";
import "../../domain/repositories/cloud_upload_repository.dart";
import "../../domain/repositories/record_ptp_repository_manager.dart";
import "../../utils/disposition_utils.dart";
import "../datasource/remote/record_ptp_api.dart";
import "../model/consumed_limit_response_model.dart";
import "../model/cutsomer_traceable_response_model.dart";
import "../model/linked_loan_account_details_response_model.dart";
import "../model/record_ptp_idempotent_res_model.dart";
import "../model/record_ptp_response_model.dart";
import "../model/supervisor_visit_response_model.dart";
import "cloud_upload_repository_impl.dart";

class RecordPtpRepositoryManagerImpl extends RecordPtpRepositoryManager {
  final NetworkConnectivityInfo networkInfo;
  late RecordPtpApi _recordPtpMomApi;
  late OutboundSyncEventDBSource _dataSource;
  late FileHandler _fileHandler;
  late CloudUploadRepository _uploadRepository;
  final IsolateOutboundSyncManager _isolateOutboundSyncManager;
  late AllocatedAccountSyncDBSource _allocatedAccountSyncDBSource;
  late MasterDatabaseConnector _masterDatabaseConnector;

  RecordPtpRepositoryManagerImpl({
    required this.networkInfo,
    RecordPtpApi? recordPtpMomApi,
    OutboundSyncEventDBSource? dataSource,
    FileHandler? fileHandler,
    CloudUploadRepository? uploadRepository,
    IsolateOutboundSyncManager? isolateOutboundSyncManager,
    AllocatedAccountSyncDBSource? allocatedAccountSyncDBSource,
    MasterDatabaseConnector? masterDatabaseConnector,
  }) : _isolateOutboundSyncManager =
            isolateOutboundSyncManager ?? IsolateOutboundSyncManager.shared {
    _recordPtpMomApi =
        recordPtpMomApi ?? RecordPtpApi(CollectionNetworkClient().dio);
    _dataSource = dataSource ??
        OutboundSyncEventDBSourceImpl(buildNumber: databaseSchemaVersion);
    _fileHandler = fileHandler ?? FileHandler(fileSystem: FileSystem());
    _uploadRepository = uploadRepository ?? CloudUploadRepositoryImpl();
    _allocatedAccountSyncDBSource = allocatedAccountSyncDBSource ??
        AllocatedAccountSyncDBSourceImpl(buildNumber: databaseSchemaVersion);
    _masterDatabaseConnector = masterDatabaseConnector ??
        MasterDatabaseConnectorImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  Future<Result<RecordPtpResponseModel>> recordPtpMom(
      {RecordPtpEntity? recordPtpEntity}) async {
    if (recordPtpEntity == null) {
      return Result.failure(ErrorResponse("", [kPtpFailure]));
    }

    if (await networkInfo.isInternetAvailable() == false) {
      return recordPtpInOffline(recordPtpEntity: recordPtpEntity);
    }

    try {
      int? idempotentId;
      var idempotentIdResponse = await _recordPtpMomApi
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
            return await recordPtpInOffline(recordPtpEntity: recordPtpEntity);
          }
          return Result.failure(idempotentIdResponseModel.errorResponse);
      }

      Result result = await _uploadRepository.uploadMediaToS3(recordPtpEntity);
      if (result is Fail) {
        if (NetworkErrorHelper.isErrorFromFrontendAndApigee(result.errorCode)) {
          return await recordPtpInOffline(recordPtpEntity: recordPtpEntity);
        }
        return Result.failure(
            ErrorResponse(result.errorCode ?? "", [result.errorMessage ?? ""]));
      }

      var requestBody = recordPtpEntity.toJson();
      var httpResponse = await _recordPtpMomApi.recordPtp(
          idempotencyId: idempotentId, requestValues: requestBody);
      RecordPtpResponseModel responseModel = httpResponse.data;
      switch (checkResponseStatus(responseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(responseModel);
        case APIStatus.failure:
          if (NetworkErrorHelper.isErrorFromFrontendAndApigee(
              responseModel.status)) {
            return await recordPtpInOffline(recordPtpEntity: recordPtpEntity);
          }
          return Result.failure(responseModel.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<CustomerTraceableEntity>> getCustomerTraceableDetails(
      {String? hpaNumber, String? dispositionType, String? contactMode}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      CustomerTraceableResponseModel customerTraceableResponseModel =
          await _recordPtpMomApi.getCustomerTraceableDetails(
              hpaNumber: hpaNumber,
              dispositionType: dispositionType,
              contactMode: contactMode);
      switch (checkResponseStatus(
          customerTraceableResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          CustomerTraceableEntity customerTraceableEntity =
              CustomerTraceableEntity();
          customerTraceableEntity.status =
              DispositionUtils.getCustomerTraceableStatus(
                  customerTraceableResponseModel.data ?? "");
          return Result.success(customerTraceableEntity);
        case APIStatus.failure:
          return Result.failure(ErrorResponse(
              customerTraceableResponseModel.errorResponse?.code ?? "",
              customerTraceableResponseModel.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<Result<SuperVisorVisitEntity>> getSuperVisorVisitDetails(
      {String? hpaNumber}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      SuperVisorVisitResponseModel superVisorVisitResponseModel =
          await _recordPtpMomApi.getSuperVisorVisitDetails(
              hpaNumber: hpaNumber);
      switch (checkResponseStatus(
          superVisorVisitResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          SuperVisorVisitEntity superVisorVisitEntity = SuperVisorVisitEntity();
          superVisorVisitEntity.status =
              DispositionUtils.getSuperVisorStatusType(
                  superVisorVisitResponseModel.data ?? "");
          return Result.success(superVisorVisitEntity);
        case APIStatus.failure:
          return Result.failure(ErrorResponse(
              superVisorVisitResponseModel.errorResponse?.code ?? "",
              superVisorVisitResponseModel.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  Future<Result<RecordPtpResponseModel>> recordPtpInOffline(
      {required RecordPtpEntity recordPtpEntity}) async {
    var dbModel = await RecordPtpRequestMapper(fileHandler: _fileHandler)
        .createRecordPtp(recordPtpEntity: recordPtpEntity);
    bool isRecordSaved = await _dataSource.addPtpRecord(dbModel: dbModel);
    if (!isRecordSaved) {
      return Result.failure(
          ErrorResponse("db error", ["can not able to save database record"]));
    }
    _isolateOutboundSyncManager.startOutboundSyncScheduler();

    return Result.success(RecordPtpResponseModel(
        status: "success",
        recordPtpMomResponseData:
            RecordPtpMomResponseData(message: kPtpRecordedSuccessfully)));
  }

  @override
  Future<Result<void>> offlineRestriction() async {
    if (await networkInfo.isInternetAvailable() == false) {
      var collectPayments = _dataSource.unSyncCollectPayments();
      if (collectPayments.length >=
          MasterConfig.dataConfig.kFEsOfflineNoOfRecipeCollectionLimit) {
        return Result.failure(ErrorResponse("ER001", []));
      }
      double totalCollectedAmount = _getTotalCollectedAmount(collectPayments);
      if (totalCollectedAmount >=
          MasterConfig.dataConfig.kFEsOfflineAmountCollectionLimit) {
        return Result.failure(ErrorResponse("ER002", []));
      }
    }
    return Result.success(null);
  }

  double _getTotalCollectedAmount(List<CollectPaymentDB> collectPayments) {
    if (collectPayments.isNotEmpty) {
      return collectPayments
          .map((e) => e.totalTransactionAmount ?? 0)
          .reduce((value, element) => value + element);
    } else {
      return 0;
    }
  }

  @override
  Future<bool> checkOnline() async {
    return networkInfo.isInternetAvailable();
  }

  @override
  Future<Result<ConsumedLimitEntity>> getConsumedLimit(
      {required String clusterId,
      required String receiptDate,
      String? amount}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      ConsumedLimitResponseModel consumedLimitResponseModel =
          await _recordPtpMomApi.getConsumedLimit(
              clusterId: clusterId, receiptDate: receiptDate, amount: amount);
      switch (checkResponseStatus(
          consumedLimitResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          ConsumedLimitEntity consumedLimitEntity = ConsumedLimitEntity();
          consumedLimitEntity.totalConsumedLimit =
              consumedLimitResponseModel.data?.totalConsumedLimit;
          return Result.success(consumedLimitEntity);
        case APIStatus.failure:
          return Result.failure(ErrorResponse(
              consumedLimitResponseModel.errorResponse?.code ?? "",
              consumedLimitResponseModel.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  @override
  Future<bool> addAddressAllocatedAccountDb(
      String hpaNumber, List<AddressEntity>? addressEntity) {
    List<ContactAddressListDB> contactAddressListDB = addressEntity
            ?.map((e) => ContactAddressListDB(e.primaryBorrowerAddressId,
                primaryBorrowerAddressType: e.primaryBorrowerAddressType,
                addressLine1: e.addressLine1,
                addressLine2: e.addressLine2,
                addressLine3: e.addressLine3,
                state: e.state,
                city: e.city))
            .toList() ??
        [];
    return /*_allocatedAccountSyncDBSource.addAddressAllocatedAccount(
        hpaNumber: hpaNumber, contactAddressListDB: contactAddressListDB)*/
        Future.value(true);
  }

  @override
  Future<Result<LinkedLoanAccountDetailsEntity>> checkLinkedLoan(
      {String? clusterId, String? userIds}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      final linkedLoanAccountDetailsResponse = await _recordPtpMomApi
          .checkLinkedLoan(clusterId: clusterId, userIds: userIds);
      switch (checkResponseStatus(
          linkedLoanAccountDetailsResponse.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          final linkedLoanAccountDetails = _mapLinkedLoanDetailsResponse(
              linkedLoanAccountDetailsResponse.data);
          return Result.success(linkedLoanAccountDetails);
        case APIStatus.failure:
          return Result.failure(ErrorResponse(
              linkedLoanAccountDetailsResponse.errorResponse?.code ?? "",
              linkedLoanAccountDetailsResponse.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  LinkedLoanAccountDetailsEntity _mapLinkedLoanDetailsResponse(
      LinkedLoanAccountDetailsDataResponseModel? responseModel) {
    return LinkedLoanAccountDetailsEntity(
      linkedLoanCount: responseModel?.linkedLoanCount,
    );
  }

  @override
  int getLinkedLoanCountFromDB({String? hpaNumber, String? clusterId}) {
    return _masterDatabaseConnector.getLinkedLoanCountFromAllocatedAccountDB(
        hpaNumber ?? "", clusterId ?? "");
  }
}
