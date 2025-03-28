import "dart:convert";

import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/post_api_db.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";
import "package:realm/realm.dart";
import "../../../../../core/collection_enums.dart";
import "../../../../../core/constants/app_constants.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/repositories/add_claims_repository.dart";
import "../datasource/add_claims_api.dart";
import "../model/submit_claims_request_model.dart";
import "../model/submit_claims_response_model.dart";

class AddClaimsRepositoryImpl extends AddClaimsRepository {
  final NetworkConnectivityInfo networkInfo;
  late AddClaimsApi _addClaimsApi;
  late OutboundSyncEventDBSource _dataSource;

  AddClaimsRepositoryImpl({
    required this.networkInfo,
    AddClaimsApi? addClaimsApi,
    OutboundSyncEventDBSource? dataSource,
  }) {
    _addClaimsApi = addClaimsApi ?? AddClaimsApi(CollectionNetworkClient().dio);
    _dataSource = dataSource ??
        OutboundSyncEventDBSourceImpl(buildNumber: databaseSchemaVersion);
  }

  @override
  Future<Result<SubmitClaimsResponseModel>> addUserClaimsData(
      {required SubmitClaimsRequest submitClaimsRequestModel}) async {
    if (!await networkInfo.isInternetAvailable()) {
      if (submitClaimsRequestModel.purposeCode == ClaimsConstants.k7Purpose &&
          submitClaimsRequestModel.subPurposeCode ==
              ClaimsConstants.k21SubPurpose) {
        bool isRecordSaved = await _dataSource.addPostRecord(
            dbModel: PostApiDB(
          ObjectId().toString(),
          apiName: APIName.addClaims.name,
          apiRequestBody: jsonEncode(submitClaimsRequestModel),
        ));
        if (isRecordSaved) {
          return Result.success(SubmitClaimsResponseModel(status: "success"));
        }
      }
      return Result.failure(ErrorResponse(kFail, []));
    }
    try {
      SubmitClaimsResponseModel response = await _addClaimsApi.addClaimsDetails(
          submitClaimsRequestModel: submitClaimsRequestModel);
      switch (checkResponseStatus(response.status?.toLowerCase() ?? "")) {
        case APIStatus.success:
          return Result.success(response);
        case APIStatus.failure:
          ErrorResponse errorResponse = ErrorResponse(
              response.errorCode ?? "", response.errorResponse?.messages ?? []);
          return Result.failure(errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
