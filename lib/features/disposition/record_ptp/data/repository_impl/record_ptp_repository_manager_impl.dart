import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/collect_payment_db.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../core/entity/contact_number_entity.dart";
import "../../../../../core/error/network_error_helper.dart";
import "../../../../../core/utils/common_utils.dart";
import "../../../../../core/utils/file_handler/file_handler.dart";
import "../../../../../core/utils/file_handler/file_system.dart";
import "../../../../../network/network_service.dart";
import "../../../../accounts/account_details/data/model/account_details_response_model.dart";
import "../../../../accounts/account_details/domain/entities/contact_address_entity.dart";
import "../../../../common/ptp_disposition_constants.dart";
import "../../../../data_sync/outbound/data/models/record_ptp_request_mapper.dart";
import "../../domain/entities/customer_traceable_entity.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/entities/record_ptp_hpa_search_entity.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../domain/entities/supervisor_visit_entity.dart";
import "../../domain/repositories/cloud _upload_repository.dart";
import "../../domain/repositories/record_ptp_repository_manager.dart";
import "../datasource/remote/record_ptp_api.dart";
import "../model/cutsomer_traceable_response_model.dart";
import "../model/record_ptp_idempotent_res_model.dart";
import "../model/record_ptp_response_model.dart";
import "../model/supervisor_visit_response_model.dart";
import "cloud _upload_repository_impl.dart";

class RecordPtpRepositoryManagerImpl extends RecordPtpRepositoryManager {
  final NetworkConnectivityInfo networkInfo;
  late RecordPtpApi _recordPtpMomApi;
  late OutboundSyncEventDBSource _dataSource;
  late FileHandler _fileHandler;
  late CloudUploadRepository _uploadRepository;

  RecordPtpRepositoryManagerImpl({
    required this.networkInfo,
    RecordPtpApi? recordPtpMomApi,
    OutboundSyncEventDBSource? dataSource,
    FileHandler? fileHandler,
    CloudUploadRepository? uploadRepository,
  }) {
    _recordPtpMomApi = recordPtpMomApi ??
        RecordPtpApi(CollectionNetworkClient().dio); //DioHelper.getDioClient()
    _dataSource = dataSource ??
        OutboundSyncEventDBSourceImpl(buildNumber: databaseSchemaVersion);
    _fileHandler = fileHandler ?? FileHandler(fileSystem: FileSystem());
    _uploadRepository = uploadRepository ?? CloudUploadRepositoryImpl();
  }

  RecordPtpHpaSearchEntity mapAccountDetailsEntity(
      AccountDetailsData? accountData) {
    return RecordPtpHpaSearchEntity(
      hpaNumber: accountData?.loanAccountNumber,
      accountType: accountData?.accountType,
      overDueAmount: accountData?.loanDetails?.totalOverdue.toString(),
      lineOfBusiness: accountData?.loanDetails?.lineOfBusiness,
      contractStatus: accountData?.loanDetails?.contractStatus,
      repoStatus: accountData?.loanDetails?.repoStatus,
      aic: accountData?.loanDetails?.aic,
      legalCharges: accountData?.loanDetails?.legalCharges,
      vehicleReleaseCharges: accountData?.loanDetails?.vehicleReleaseCharges,
      cashHandlingCharges: accountData?.loanDetails?.cashHandlingCharges,
      currentDemand: accountData?.loanDetails?.currentDemand,
      overdueDemand: accountData?.loanDetails?.overdueDemand,
      chequeReturnCharges: accountData?.loanDetails?.chequeReturnCharges,
      contactAddressEntity: accountData?.primaryBorrower?.contactAddress
          ?.map((e) => ContactAddressEntity(
              type: e.type,
              state: e.state,
              city: e.city,
              addressLine2: e.addressLine2,
              addressLine1: e.addressLine1))
          .toList(),
      contactNumberEntity: accountData?.primaryBorrower?.contactNumber
          ?.map((e) =>
              ContactNumberEntity(type: e.type, phoneNumber: e.phoneNumber))
          .toList(),
      legalInitiated: "", //TODO: need to add from server
    );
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

    Result result = await _uploadRepository.uploadMediaToS3(recordPtpEntity);
    if (result is Fail) {
      if (NetworkErrorHelper.isErrorFromFrontendAndApigee(result.errorCode)) {
        return await recordPtpInOffline(recordPtpEntity: recordPtpEntity);
      }
      return Result.failure(
          ErrorResponse(result.errorCode ?? "", [result.errorMessage ?? ""]));
    }

    var requestBody = recordPtpEntity.toJson();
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
    if (await networkInfo.isConnected() == false) {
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
              CommonUtils.getCustomerTraceableStatus(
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
    if (await networkInfo.isConnected() == false) {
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
          superVisorVisitEntity.status = CommonUtils.getSuperVisorStatusType(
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
    if (isRecordSaved) {
      return Result.success(RecordPtpResponseModel(
          status: "success",
          recordPtpMomResponseData:
              RecordPtpMomResponseData(message: kPtpRecordedSuccessfully)));
    } else {
      return Result.failure(
          ErrorResponse("db error", ["can not able to save database record"]));
    }
  }

  @override
  Future<Result<void>> offlineRestriction() async {
    if (await networkInfo.isConnected() == false) {
      var collectPayments = _dataSource.unSyncCollectPayments();
      if (collectPayments.length >=
          DispositionConfig.kFEsOfflineNoOfRecipeCollectionLimit) {
        return Result.failure(ErrorResponse("ER001", []));
      }
      double totalCollectedAmount = _getTotalCollectedAmount(collectPayments);
      if (totalCollectedAmount >=
          DispositionConfig.kFEsOfflineAmountCollectionLimit) {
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
    return networkInfo.isConnected();
  }
}
