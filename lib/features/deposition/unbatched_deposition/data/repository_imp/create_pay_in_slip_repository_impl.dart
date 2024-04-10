import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/create_pay_in_slip_entity.dart";
import "../../domain/repositories/create_pay_in_slip_repository.dart";
import "../datasource/remote/create_pay_in_slip_api.dart";
import "../model/create_pay_in_slip_request_model.dart";
import "../model/create_pay_in_slip_response_model.dart";

class CreatePayInSlipRepositoryImpl extends CreatePayInSlipRepository {
  final NetworkConnectivityInfo networkInfo;
  late final CreatePayInSlipApi _createPayInSlipApi;

  CreatePayInSlipRepositoryImpl(
      {required this.networkInfo, CreatePayInSlipApi? createPayInSlipApi}) {
    _createPayInSlipApi =
        createPayInSlipApi ?? CreatePayInSlipApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<CreatePayInSlipEntity>> createPayInSlip(
      CreatePayInSlipRequestModel createPayInSlipRequestModel) async {
    if (await networkInfo.isInternetAvailable() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      CreatePayInSlipResponseModel response =
          await _createPayInSlipApi.createPayInSlipService(
              createPayInSlipRequestModel: createPayInSlipRequestModel);
      switch (checkResponseStatus(response.status.toLowerCase())) {
        case APIStatus.success:
          return Result.success(CreatePayInSlipEntity(
              status: response.status,
              message: response.data.message ?? "",
              payInSlipNo: response.data.payInSlipNo ?? []));
        case APIStatus.failure:
          return Result.failure(response.errorResponse);
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
