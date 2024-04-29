import "package:network/repository/models/result.dart";
import "../entities/re_generate_otp_entity.dart";

abstract class RegenerateOtpRepository {
  Future<Result<RegenerateOtpEntity>> requestReGenerateOtp(
      {String? customerNumber, String? ipAddress});
}
