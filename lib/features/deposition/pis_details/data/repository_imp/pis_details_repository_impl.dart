import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../bank_branch_deposition/data/repository_imp/deposition_entity_mapper.dart";
import "../../domain/entities/pis_details_entity.dart";
import "../../domain/repositories/pis_details_repository.dart";
import "../datasource/remote/pis_details_api.dart";
import "../model/pis_details_request_model.dart";
import "../model/pis_details_response_model.dart";

class PISDetailsRepositoryImpl extends PISDetailsRepository {
  final NetworkConnectivityInfo networkInfo;
  late final PISDetailsApi _pisDetailsApi;

  PISDetailsRepositoryImpl(
      {required this.networkInfo, PISDetailsApi? pisDetailsApi}) {
    _pisDetailsApi =
        pisDetailsApi ?? PISDetailsApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<PISDetailsEntity>> fetchPISDetails(
      {required PISDetailsRequestModel pisDetailsRequestModel}) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      PISDetailsResponseModel response = await _pisDetailsApi.getPISDetails(
          payInSlipNo: pisDetailsRequestModel.payInSlipNo);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(DepositionEntityMapper.mapPISDetailsEntity(
              response.pisDetailsData));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
