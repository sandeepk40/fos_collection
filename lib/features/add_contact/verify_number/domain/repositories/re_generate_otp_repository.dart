import "package:network/repository/models/result.dart";
import "../entities/re_generate_otp_entity.dart";

abstract class ReGenerateOtpRepository{
  Future<Result<ReGenerateOtpEntity>> requestReGenerateOtp(
      {String? customerNumber,String? ipAddress});
}