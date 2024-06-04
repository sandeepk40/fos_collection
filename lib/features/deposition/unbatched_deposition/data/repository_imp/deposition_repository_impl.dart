import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../../bank_branch_deposition/data/repository_imp/deposition_entity_mapper.dart";
import "../../domain/entities/deposition_entity.dart";
import "../../domain/repositories/deposition_list_repository.dart";
import "../datasource/remote/payment_deposition_api.dart";
import "../model/deposition_response_model.dart";

class DepositionRepositoryImpl extends DepositionPaymentRepository {
  final NetworkConnectivityInfo networkInfo;
  late final DepositionPaymentApi _depositionPaymentApi;

  DepositionRepositoryImpl(
      {required this.networkInfo, DepositionPaymentApi? depositionPaymentApi}) {
    _depositionPaymentApi = depositionPaymentApi ??
        DepositionPaymentApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<DepositionEntity>> fetchDepositionPayment() async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      DepositionResponseModel response =
          await _depositionPaymentApi.fetchPaymentDepositionList();
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(DepositionEntityMapper.mapDepositionListEntity(
              response.depositionData));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
