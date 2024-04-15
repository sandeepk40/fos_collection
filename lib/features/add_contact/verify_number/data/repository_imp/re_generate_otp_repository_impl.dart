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

class ReGenerateOtpRepositoryImpl extends ReGenerateOtpRepository {
  final NetworkConnectivityInfo networkInfo;
  late ReGenerateOtpApi _reGenerateOtpApi;

  ReGenerateOtpRepositoryImpl(
      {required this.networkInfo,
      required ReGenerateOtpApi? reGenerateOtpApi}) {
    _reGenerateOtpApi =
        reGenerateOtpApi ?? ReGenerateOtpApi(CollectionNetworkClient().dio);
  }

  @override
  Future<Result<ReGenerateOtpEntity>> requestReGenerateOtp(
      {String? customerNumber, String? ipAddress}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      final ReGenerateOtpRequestModel reGenerateOtpRequestModel =
          ReGenerateOtpRequestModel(
              ipaddress: ipAddress ?? "",
              email: "",
              mobile: customerNumber ?? "");
      ReGenerateOtpResponseModel response =
          await _reGenerateOtpApi.requestReGenerateOtpCall(
              reGenerateOtpRequestModel: reGenerateOtpRequestModel);
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          ReGenerateOtpEntity reGenerateOtpEntity = ReGenerateOtpEntity();
          reGenerateOtpEntity.message = response.data?.message ?? "";
          return Result.success(reGenerateOtpEntity);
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
