import "package:network/repository/models/result.dart";
import "../entities/generate_otp_entity.dart";

abstract class GenerateOtpRepository {
  Future<Result<GenerateOtpEntity>> requestGenerateOtp(
      {String? customerNumber, String? ipAddress});
}
