import "package:network/endpoints/common/error_response.dart";

import "../../../../../../core/constants/app_strings.dart";
import "../../../../../../network/network_service.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../bank_branch_deposition/data/repository_imp/deposition_entity_mapper.dart";
import "../../domain/enitities/rectify_pis_entity.dart";
import "../../domain/repositories/rectify_pis_repository.dart";
import "../datasource/remote/rectify_pis_api.dart";
import "../model/rectify_pis_request_model.dart";
import "../model/rectify_pis_response_model.dart";

class RectifyPisRepositoryImpl extends RectifyPisRepository {
  final NetworkConnectivityInfo networkInfo;
  late final RectifyPisApi _rectifyPisApi;

  RectifyPisRepositoryImpl({
    required this.networkInfo,
    RectifyPisApi? rectifyPisApi,
  }) {
    _rectifyPisApi =
        rectifyPisApi ?? RectifyPisApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<RectifyPisEntity>> fetchRectifiedPisDetails(
      {required RectifyPisRequestModel rectifyPisRequestModel}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      RectifyPisResponseModel response =
          await _rectifyPisApi.getRectifiedPisDetails(
              paymentMode: rectifyPisRequestModel.paymentMode,
              accountType: rectifyPisRequestModel.accountType,
              pisNo: rectifyPisRequestModel.pisNo,
              reason: rectifyPisRequestModel.reason,
              reasonType: rectifyPisRequestModel.reasonType);

      switch (checkResponseStatus(response.status)) {
        case APIStatus.success:
          return Result.success(RectifyPisEntity(
            unBatchedPaymentEntity:
                DepositionEntityMapper.mapUnBatchedPaymentEntity(
              response.rectifyPisData?.unbatchedPayments,
            ),
            pisDetailsEntityList: response.rectifyPisData?.pisDetails
                ?.map((e) => DepositionEntityMapper.mapPISDetailsEntity(e))
                .toList(),
          ));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
