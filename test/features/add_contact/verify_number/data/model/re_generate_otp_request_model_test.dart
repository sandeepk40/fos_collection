import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/re_generate_otp_request_model.dart";

void main() {
  group("ReGenerateOtpRequestModel Test", () {
    test("Test JSON Serialization", () {
      final model = ReGenerateOtpRequestModel(
        ipaddress: "192.168.1.1",
        email: "test@example.com",
        mobile: "1234567890",
      );
      final json = model.toJson();
      expect(json["ipaddress"], "192.168.1.1");
      expect(json["email"], "test@example.com");
      expect(json["mobile"], "1234567890");
    });
    test("Test JSON Deserialization", () {
      final json = {
        "ipaddress": "192.168.1.1",
        "email": "test@example.com",
        "mobile": "1234567890"
      };
      final model = ReGenerateOtpRequestModel.fromJson(json);
      expect(model.ipaddress, "192.168.1.1");
      expect(model.email, "test@example.com");
      expect(model.mobile, "1234567890");
    });
    test("Test Constructor Initialization", () {
      final model = ReGenerateOtpRequestModel(
        ipaddress: "192.168.1.1",
        email: "test@example.com",
        mobile: "1234567890",
      );
      expect(model.ipaddress, "192.168.1.1");
      expect(model.email, "test@example.com");
      expect(model.mobile, "1234567890");
    });

    test("Test Inequality", () {
      final model1 = ReGenerateOtpRequestModel(
        ipaddress: "192.168.1.1",
        email: "test@example.com",
        mobile: "1234567890",
      );
      final model2 = ReGenerateOtpRequestModel(
        ipaddress: "192.168.1.1",
        email: "test@example.com",
        mobile: "0987654321", // Different mobile number
      );
      expect(model1, isNot(equals(model2)));
    });
  });
}
