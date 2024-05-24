import "package:network/endpoints/common/error_response.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../../core/constants/app_strings.dart";
import "../../../../../network/network_service.dart";
import "../../domain/entities/verify_otp_entity.dart";
import "../../domain/repositories/verify_otp_repository.dart";
import "../datasource/remote/verify_otp_api.dart";
import "package:network/repository/models/result.dart";
import "../model/verify_otp_request_model.dart";
import "../model/verify_otp_response_model.dart" hide Result;

class VerifyOtpRepositoryImpl extends VerifyOtpRepository {
  final NetworkConnectivityInfo networkInfo;
  final VerifyOtpApi verifyOtpApi;

  VerifyOtpRepositoryImpl(
      {NetworkConnectivityInfo? networkInfo, VerifyOtpApi? verifyOtpApi})
      : networkInfo = networkInfo ?? NetworkConnectivityInfo(),
        verifyOtpApi =
            verifyOtpApi ?? VerifyOtpApi(CollectionNetworkClient().dio);

  @override
  Future<Result<VerifyOtpEntity>> requestVerifyOtp(
      {String? customerNumber, String? ipAddress, String? otp}) async {
    if (await networkInfo.isConnected() == false) {
      return Result.failure(ErrorResponse("", [noInternetConnection]));
    }
    try {
      final VerifyOtpRequestModel verifyOtpRequestModel = VerifyOtpRequestModel(
          ipaddress: ipAddress ?? "",
          otp: otp ?? "",
          // mobile: customerNumber ?? ""
          mobile: "9729899471" ?? ""
      );
      VerifyOtpResponseModel response = await verifyOtpApi.requestVerifyOtpCall(
          verifyOtpRequestModel: verifyOtpRequestModel);
      switch (checkResponseStatus(response.status ?? "")) {
        case APIStatus.success:
          VerifyOtpEntity verifyOtpEntity = VerifyOtpEntity();

          if (response.data?.success == "true") {
            verifyOtpEntity.status = true;
            verifyOtpEntity.message =
                response.data?.result?.statusMessage ?? "";
          } else if (response.data?.success == "false") {
            verifyOtpEntity.status = false;
            verifyOtpEntity.message =
                response.data?.result?.statusMessage ?? "";
          }

          return Result.success(verifyOtpEntity);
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
