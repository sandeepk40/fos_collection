import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/repositories/add_claims_repository.dart";
import "../datasource/add_claims_api.dart";
import "../model/submit_claims_request_model.dart";
import "../model/submit_claims_response_model.dart";

class AddClaimsRepositoryImpl extends AddClaimsRepository {
  final NetworkConnectivityInfo networkInfo;
  late AddClaimsApi _addClaimsApi;

  AddClaimsRepositoryImpl({
    required this.networkInfo,
    AddClaimsApi? addClaimsApi,
  }) {
    _addClaimsApi = addClaimsApi ?? AddClaimsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<SubmitClaimsResponseModel>> addUserClaimsData(
      {required SubmitClaimsRequest submitClaimsRequestModel}) async {
    try {
      if (!await networkInfo.isInternetAvailable()) {
        return Result.failure(ErrorResponse(kFail, []));
      }
      SubmitClaimsResponseModel response = await _addClaimsApi.addClaimsDetials(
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
