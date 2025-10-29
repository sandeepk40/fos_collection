import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:database/collection/data_sync/tables/allocated_account_db.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../../../core/constants/app_constants.dart";
import "../../../../../../../core/constants/app_strings.dart";
import "../../../../../../../network/network_service.dart";
import "../../../../../../common/account/domain/entities/contact_address_entity.dart";
import "../../../../../../disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "../../../../../../disposition/record_ptp/data/model/consumed_limit_response_model.dart";
import "../../../../../../disposition/record_ptp/data/model/cutsomer_traceable_response_model.dart";
import "../../../../../../disposition/record_ptp/data/model/linked_loan_account_details_response_model.dart";
import "../../../../../../disposition/record_ptp/data/model/record_ptp_idempotent_res_model.dart";
import "../../../../../../disposition/record_ptp/data/model/record_ptp_response_model.dart";
import "../../../../../../disposition/record_ptp/data/model/supervisor_visit_response_model.dart";
import "../../../../../../disposition/record_ptp/data/repository_impl/cloud_upload_repository_impl.dart";
import "../../../../../../disposition/record_ptp/domain/entities/consumed_limit_entity.dart";
import "../../../../../../disposition/record_ptp/domain/entities/customer_traceable_entity.dart";
import "../../../../../../disposition/record_ptp/domain/entities/linked_loan_account_details_entity.dart";
import "../../../../../../disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "../../../../../../disposition/record_ptp/domain/entities/supervisor_visit_entity.dart";

import "../../../../../../disposition/record_ptp/utils/disposition_utils.dart";
import "../../domain/repositories/sme_cloud_upload_repository.dart";
import "../../domain/repositories/sme_record_ptp_repository_manager.dart";
import "sme_cloud_upload_repository_impl.dart";

class SmeRecordPtpRepositoryManagerImpl extends SmeRecordPtpRepositoryManager {
  final NetworkConnectivityInfo networkInfo;
  late RecordPtpApi _recordPtpMomApi;
  late SmeCloudUploadRepository _uploadRepository;
  late AllocatedAccountSyncDBSource _allocatedAccountSyncDBSource;

  SmeRecordPtpRepositoryManagerImpl({
    required this.networkInfo,
    RecordPtpApi? recordPtpMomApi,
    SmeCloudUploadRepository? uploadRepository,
    AllocatedAccountSyncDBSource? allocatedAccountSyncDBSource,
  }) {
    _recordPtpMomApi =
        recordPtpMomApi ?? RecordPtpApi(CollectionNetworkClient().dio);
    _uploadRepository = uploadRepository ?? SmeCloudUploadRepositoryImpl();
    _allocatedAccountSyncDBSource = allocatedAccountSyncDBSource ??
        AllocatedAccountSyncDBSourceImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  Future<Result<RecordPtpResponseModel>> recordPtpMom(
      {RecordPtpEntity? recordPtpEntity}) async {
    if (recordPtpEntity == null) {
      return Result.failure(ErrorResponse("", [kPtpFailure]));
    }

    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [kPtpFailure]));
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
          return Result.failure(idempotentIdResponseModel.errorResponse);
      }

      Result result =
          await _uploadRepository.uploadMediaToSmeDms(recordPtpEntity);
      if (result is Fail) {
        return Result.failure(
            ErrorResponse(result.errorCode ?? "", [result.errorMessage ?? ""]));
      }

      var requestBody = recordPtpEntity.toSmeJson();
      var httpResponse = await _recordPtpMomApi.recordPtp(
          idempotencyId: idempotentId, requestValues: requestBody);
      RecordPtpResponseModel responseModel = httpResponse.data;
      switch (checkResponseStatus(responseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(responseModel);
        case APIStatus.failure:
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
      {String? hpaNumber,
      String? srVisitReqStat,
      String? srVisitStatusDspDate,
      String? srVisitStatusExpDate}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      SuperVisorVisitResponseModel superVisorVisitResponseModel =
          await _recordPtpMomApi.getSuperVisorVisitDetails(
              hpaNumber: hpaNumber,
              srVisitReqStat: srVisitReqStat,
              srVisitStatusDspDate: srVisitStatusDspDate,
              srVisitStatusExpDate: srVisitStatusExpDate);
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
    return _allocatedAccountSyncDBSource.addAddressAllocatedAccount(
        hpaNumber: hpaNumber, contactAddressListDB: contactAddressListDB);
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
    return _allocatedAccountSyncDBSource
        .getLinkedLoanCountFromAllocatedAccountDB(
            hpaNumber ?? "", clusterId ?? "");
  }
}
