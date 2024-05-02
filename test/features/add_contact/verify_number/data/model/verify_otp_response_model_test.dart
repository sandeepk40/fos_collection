import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/verify_otp_response_model.dart";

void main() {
  group("VerifyOtpResponseModel Test", () {
    test("Test JSON Serialization", () {
      final data = Data(
        success: "true",
        statusCode: "200",
        message: "Success",
        result: Result(statusMessage: "OTP verified successfully"),
      );
      final responseModel = VerifyOtpResponseModel(
        status: "success",
        data: data,
      );
      final json = responseModel.toJson();
      expect(json["status"], "success");
    });
    test("Test JSON Deserialization", () {
      final json = {
        "status": "success",
        "data": {
          "success": "true",
          "statusCode": "200",
          "message": "Success",
          "result": {"statusMessage": "OTP verified successfully"}
        }
      };
      final responseModel = VerifyOtpResponseModel.fromJson(json);
      expect(responseModel.status, "success");
      expect(responseModel.data?.success, "true");
      expect(responseModel.data?.statusCode, "200");
      expect(responseModel.data?.message, "Success");
      expect(
          responseModel.data?.result?.statusMessage, "OTP verified successfully");
    });
    test("Test Constructor Initialization", () {
      final data = Data(
        success: "true",
        statusCode: "200",
        message: "Success",
        result: Result(statusMessage: "OTP verified successfully"),
      );
      final responseModel = VerifyOtpResponseModel(
        status: "success",
        data: data,
      );
      expect(responseModel.status, "success");
      expect(responseModel.data?.success, "true");
      expect(responseModel.data?.statusCode, "200");
      expect(responseModel.data?.message, "Success");
      expect(
          responseModel.data?.result?.statusMessage, "OTP verified successfully");
    });
    // Add more test cases for error response handling, equality, edge cases, etc.
  });
}
