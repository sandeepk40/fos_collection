import "package:network/repository/models/result.dart";
import "../entities/verify_otp_entity.dart";

abstract class VerifyOtpRepository {
  Future<Result<VerifyOtpEntity>> requestVerifyOtp(
      {String? customerNumber, String? ipAddress, String? otp});
}
