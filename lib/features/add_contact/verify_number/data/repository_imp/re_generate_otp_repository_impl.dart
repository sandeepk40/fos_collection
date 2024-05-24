import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "package:network/repository/models/result.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/re_generate_otp_entity.dart";
import "../../domain/repositories/re_generate_otp_repository.dart";
import "../datasource/remote/re_generate_otp_api.dart";
import "../model/re_generate_otp_request_model.dart";
import "../model/re_generate_otp_response_model.dart" hide Result;

class RegenerateOtpRepositoryImpl extends RegenerateOtpRepository {
  final NetworkConnectivityInfo _networkInfo;
  final RegenerateOtpApi _reGenerateOtpApi;

  RegenerateOtpRepositoryImpl(
      {NetworkConnectivityInfo? networkInfo,
      RegenerateOtpApi? reGenerateOtpApi})
      : _networkInfo = networkInfo ?? NetworkConnectivityInfo(),
        _reGenerateOtpApi =
            reGenerateOtpApi ?? RegenerateOtpApi(CollectionNetworkClient().dio);

  @override
  Future<Result<RegenerateOtpEntity>> requestReGenerateOtp(
      {String? customerNumber, String? ipAddress}) async {
    if (await _networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      final RegenerateOtpRequestModel reGenerateOtpRequestModel =
          RegenerateOtpRequestModel(
              ipaddress: ipAddress ?? "",
              email: "",
              // mobile: customerNumber ?? ""
              mobile: "9729899471" ?? ""
          );
      RegenerateOtpResponseModel response =
          await _reGenerateOtpApi.requestReGenerateOtpCall(
              reGenerateOtpRequestModel: reGenerateOtpRequestModel);
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          RegenerateOtpEntity regenerateOtpEntity = RegenerateOtpEntity();
          regenerateOtpEntity.message = response.data?.message ?? "";
          return Result.success(regenerateOtpEntity);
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
