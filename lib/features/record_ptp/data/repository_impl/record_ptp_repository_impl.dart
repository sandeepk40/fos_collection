import "package:fos_collection/features/record_ptp/data/model/record_ptp_idempotent_res_model.dart";

import "../../../../core/constants/app_constants.dart";
import "../../../../core/constants/app_strings.dart";
import "../../../../core/utils/file_handler.dart";
import "../../../account_details/data/datasource/remote/account_details_api.dart";
import "../../../account_details/data/model/account_details_response_model.dart";
import "../../../account_details/domain/entities/contact_address_entity.dart";
import "../../../allocated_accountsync/data/datasource/outbound_sync_event_db_source_impl.dart";
import "../../../allocated_accountsync/data/models/record_ptp_request_mapper.dart";
import "../../domain/entities/record_ptp_entity.dart";
import "../../domain/entities/record_ptp_hpa_search_entity.dart";
import "../../../../network/network_service.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import '../../../../core/entity/contact_number_entity.dart';
import "../../domain/repositories/record_ptp_repository.dart";
import "../datasource/remote/record_ptp_api.dart";
import "../model/record_ptp_response_model.dart";

class RecordPtpMomRepositoryImpl extends RecordPtpRepository {
  final NetworkConnectivityInfo networkInfo;
  late RecordPtpApi _recordPtpMomApi;
  late AccountDetailsApi _accountDetailsApi;
  late OutboundSyncEventDBSource _dataSource;
  late FileHandler _fileHandler;

  RecordPtpMomRepositoryImpl(
      {required this.networkInfo,
      RecordPtpApi? recordPtpMomApi,
      AccountDetailsApi? accountDetailsApi,
      OutboundSyncEventDBSource? dataSource,
      FileHandler? fileHandler}) {
    _recordPtpMomApi = recordPtpMomApi ??
        RecordPtpApi(CollectionNetworkClient().dio); //DioHelper.getDioClient()
    _accountDetailsApi =
        accountDetailsApi ?? AccountDetailsApi(CollectionNetworkClient().dio);
    _dataSource = dataSource ?? OutboundSyncEventDBSourceImpl();
    _fileHandler = fileHandler ?? FileHandler(fileSystem: FileSystem());
  }

  @override
  Future<Result<RecordPtpHpaSearchEntity>> searchAccountDetailsHpaNumber(
      {String? hpaNumber}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      AccountDetailsResponseModel response = await _accountDetailsApi
          .fetchAccountDetails(hpaNumber: hpaNumber ?? "");
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          if (response.accountData != null &&
              response.accountData!.accountDetails != null &&
              response.accountData!.accountDetails!.isNotEmpty) {
            return Result.success(mapAccountDetailsEntity(
                response.accountData?.accountDetails?.first ??
                    AccountDetailsData()));
          } else {
            return Result.failure(ErrorResponse(kNoHpaFound, [kNoDataFound]));
          }
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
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
    var requestBody = recordPtpEntity.toJson();
    if (await networkInfo.isConnected() == false) {
      // return await recordPtpInOffline(recordPtpEntity: recordPtpEntity);
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      int? idempotentId;
      RecordPtpIdempotentIdResponseModel idempotentIdResponseModel =
          await _recordPtpMomApi.createRecordPtpUniqueIdempotentId(
              requestType: "disposition");
      switch (checkResponseStatus(
          idempotentIdResponseModel.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          idempotentId = idempotentIdResponseModel.data?.idempotenetId ?? 0;
          break;
        case APIStatus.failure:
          return Result.failure(idempotentIdResponseModel.errorResponse);
      }

      RecordPtpResponseModel response = await _recordPtpMomApi.recordPtp(
          idempotencyId: idempotentId, requestValues: requestBody);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          // if (response.status != "error") {
          //   return await recordPtpInOffline(recordPtpEntity: recordPtpEntity);
          // }
          List<String> messages = [];
          messages.add(response.recordPtpMomResponseData?.message ?? "");
          ErrorResponse errorResponse = ErrorResponse("", messages);
          return Result.failure(errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  // Future<Result<RecordPtpResponseModel>> recordPtpInOffline(
  //     {required RecordPtpEntity recordPtpEntity}) async {
  //   var dbModel = await RecordPtpRequestMapper(fileHandler: _fileHandler).createRecordPtp(
  //       recordPtpEntity: recordPtpEntity);
  //   await _dataSource.addPtpRecord(dbModel: dbModel);
  //   return Result.success(RecordPtpResponseModel(
  //       status: "success",
  //       recordPtpMomResponseData:
  //           RecordPtpMomResponseData(message: kPtpRecordedSuccessfully)));
  // }
}
