import "dart:convert";
import "package:database/collection/data_sync/models/constants.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:dio/dio.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../accounts/account_details/data/datasource/remote/record_payment_print_api.dart";
import "../../../../accounts/account_details/data/model/record_print_request_model.dart";
import "../../../../claims/add_claims/data/datasource/add_claims_api.dart";
import "../../../../claims/add_claims/data/model/submit_claims_request_model.dart";
import "../../../../claims/add_claims/data/model/submit_claims_response_model.dart";
import "../../../../common/services/domain/repository/common_service_repository.dart";
import "../../domain/repository/outbound_sync_event.dart";

import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/error/network_error_helper.dart";
import "../../../../accounts/account_details/data/model/record_print_response_model.dart";

class PostEventOutboundSyncEventImpl implements PostEventOutboundSyncEvent {
  late OutboundSyncEventDBSource dbSource;
  late CommonServiceRepository commonServiceRepository;
  late final RecordPrintApi recordPrintApi;
  late final AddClaimsApi addClaimsApi;

  PostEventOutboundSyncEventImpl(
      {required this.recordPrintApi,
      required this.addClaimsApi,
      required this.dbSource,
      required this.commonServiceRepository});

  @override
  Future<bool> execute({required String id}) async {
    try {
      var dbModel = dbSource.getPendingPostCallEvents(id: id);
      if (dbModel != null) {
        if (dbModel.apiName == APIName.recordPrint.name) {
          final Result<dynamic> result = await _paymentRecordReceipt(
              recordPrintRequestModel: RecordPrintRequestModel.fromJson(
                  json.decode(dbModel.apiRequestBody ?? "")));
          if (result is Success<dynamic>) {
            await dbSource.updateSyncEvent(
              id: id,
              syncStatus: OutboundSyncEventDBConstants.completed,
            );
            return true;
          } else if (result is Fail<dynamic>) {
            if (NetworkErrorHelper.isErrorFromBackend(result.errorCode)) {
              await dbSource.updateSyncEvent(
                id: id,
                syncStatus: OutboundSyncEventDBConstants.failed,
                syncError: result.errorMessage,
              );
            }
          }
        }
        if (dbModel.apiName == APIName.addClaims.name) {
          final Result<dynamic> result = await _addClaimsApiCall(
              submitClaimsRequest: SubmitClaimsRequest.fromJson(
                  json.decode(dbModel.apiRequestBody ?? "")));
          if (result is Success<dynamic>) {
            await dbSource.updateSyncEvent(
              id: id,
              syncStatus: OutboundSyncEventDBConstants.completed,
            );
            return true;
          } else if (result is Fail<dynamic>) {
            if (NetworkErrorHelper.isErrorFromBackend(result.errorCode)) {
              await dbSource.updateSyncEvent(
                id: id,
                syncStatus: OutboundSyncEventDBConstants.failed,
                syncError: result.errorMessage,
              );
            }
          }
        }
      }
    } catch (_) {
      return false;
    }
    return false;
  }

  Future<Result<dynamic>> _paymentRecordReceipt(
      {required RecordPrintRequestModel recordPrintRequestModel}) async {
    try {
      var httpResponse = await recordPrintApi.recordPrint(
          recordPrintRequestModel: recordPrintRequestModel);
      RecordPrintResponseModel responseModel = httpResponse.data;
      switch (checkResponseStatus(responseModel.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(responseModel);
        case APIStatus.failure:
          if (NetworkErrorHelper.isErrorFromBackendAndApigee(
              responseModel.status)) {
            await commonServiceRepository.saveErrorApiDetailsIntoDB(
                requestBody: recordPrintRequestModel.toJson(),
                response: httpResponse.response,
                page: ApiPageConstants.accountDetailPage);
          }
          return Result.failure(ErrorResponse(responseModel.status,
              responseModel.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }

  Future<Result<dynamic>> _addClaimsApiCall(
      {required SubmitClaimsRequest submitClaimsRequest}) async {
    try {
      var httpResponse = await addClaimsApi.addClaimsDetails(
          submitClaimsRequestModel: submitClaimsRequest);
      SubmitClaimsResponseModel responseModel = httpResponse;
      switch (checkResponseStatus(responseModel.status?.toLowerCase())) {
        case APIStatus.success:
          return Result.success(responseModel);
        case APIStatus.failure:
          if (NetworkErrorHelper.isErrorFromBackendAndApigee(
              responseModel.status)) {
            await commonServiceRepository.saveErrorApiDetailsIntoDB(
                requestBody: submitClaimsRequest.toJson(),
                response: Response(
                    requestOptions: RequestOptions(), data: responseModel),
                page: ApiPageConstants.visitToBase);
          }
          return Result.failure(ErrorResponse(responseModel.status ?? "",
              responseModel.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
