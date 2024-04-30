import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/add_contact/add_number/data/model/generate_otp_response_model.dart";


void main() {
  group("GenerateOtpResponseModel", () {
    test("Constructor should initialize correctly", () {
      final data = Data(
        success: "true",
        statusCode: "200",
        message: "Success",
        result: Result(statusMessage: "Message"),
      );

      final generateOtpResponse = GenerateOtpResponseModel(
        status: "success",
        data: data,
      );

      expect(generateOtpResponse.status, "success");
      expect(generateOtpResponse.data, data);
      expect(generateOtpResponse.errorResponse, isNull);
    });



    test("fromJson() should return a GenerateOtpResponseModel instance", () {
      final json = {
        "status": "success",
        "data": {
          "success": "true",
          "statusCode": "200",
          "message": "Success",
          "result": {"statusMessage": "Message"}
        },
        "errorResponse": null
      };

      final generateOtpResponse = GenerateOtpResponseModel.fromJson(json);

      expect(generateOtpResponse.status, "success");
      expect(generateOtpResponse.data?.success, "true");
      expect(generateOtpResponse.data?.statusCode, "200");
      expect(generateOtpResponse.data?.message, "Success");
      expect(generateOtpResponse.data?.result?.statusMessage, "Message");
      expect(generateOtpResponse.errorResponse, isNull);
    });



    test("Equality comparison should work correctly", () {
      final data = Data(
        success: "true",
        statusCode: "200",
        message: "Success",
        result: Result(statusMessage: "Message"),
      );

      final generateOtpResponse1 = GenerateOtpResponseModel(
        status: "success",
        data: data,
      );

      final generateOtpResponse2 = GenerateOtpResponseModel(
        status: "success",
        data: data,
      );

      final generateOtpResponse3 = GenerateOtpResponseModel(
        status: "failure",
        data: data,
      );

      expect(generateOtpResponse1==generateOtpResponse2,isFalse);
      expect(generateOtpResponse1 == generateOtpResponse3, isFalse);
    });
  });
}
