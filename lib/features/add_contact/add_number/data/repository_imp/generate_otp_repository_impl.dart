import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/generate_otp_entity.dart";
import "../../domain/repositories/generate_otp_repository.dart";
import "../datasource/remote/generate_otp_api.dart";
import "../model/generate_otp_request_model.dart";
import "../model/generate_otp_response_model.dart" hide Result;

class GenerateOtpRepositoryImpl extends GenerateOtpRepository {
  final NetworkConnectivityInfo _networkInfo;
  final GenerateOtpApi _generateOtpApi;

  GenerateOtpRepositoryImpl(
      {NetworkConnectivityInfo? networkInfo, GenerateOtpApi? generateOtpApi})
      : _networkInfo = networkInfo ?? NetworkConnectivityInfo(),
        _generateOtpApi =
            generateOtpApi ?? GenerateOtpApi(CollectionNetworkClient().dio);

  @override
  Future<Result<GenerateOtpEntity>> requestGenerateOtp({
    String? customerNumber,
    String? ipAddress,
  }) async {
    if (await _networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      final GenerateOtpRequestModel generateOtpRequestModel =
          GenerateOtpRequestModel(
              ipaddress: ipAddress ?? "",
              email: "",
              // mobile: customerNumber ?? ""
              mobile: "9729899471" ?? ""
          );
      GenerateOtpResponseModel response =
          await _generateOtpApi.requestGenerateOtpCall(
              generateOtpRequestModel: generateOtpRequestModel);
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          GenerateOtpEntity generateOtpEntity = GenerateOtpEntity();
          generateOtpEntity.message = response.data?.message ?? "";
          return Result.success(generateOtpEntity);
        case APIStatus.failure:
          return Result.failure(ErrorResponse(
              response.errorResponse?.code ?? "",
              response.errorResponse?.messages ?? []));
      }
    } catch (e) {
      return Result.apiFailure(e);
    }
  }
}
