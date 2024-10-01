import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/add_contact/add_number/data/model/generate_otp_request_model.dart";

void main() {
  group("GenerateOtpRequestModel", () {
    test("Constructor should initialize correctly", () {
      final generateOtpRequest = GenerateOtpRequestModel(
        ipaddress: "127.0.0.1",
        email: "test@example.com",
        mobile: "1234567890",
      );

      expect(generateOtpRequest.ipaddress, "127.0.0.1");
      expect(generateOtpRequest.email, "test@example.com");
      expect(generateOtpRequest.mobile, "1234567890");
    });

    test("toJson() should return the correct map", () {
      final generateOtpRequest = GenerateOtpRequestModel(
        ipaddress: "127.0.0.1",
        email: "test@example.com",
        mobile: "1234567890",
      );

      final json = generateOtpRequest.toJson();
      expect(json["ipaddress"], "127.0.0.1");
      expect(json["email"], "test@example.com");
      expect(json["mobile"], "1234567890");
    });

    test("fromJson() should return a GenerateOtpRequestModel instance", () {
      //arrange
      final json = {
        "ipaddress": "127.0.0.1",
        "email": "test@example.com",
        "mobile": "1234567890",
      };

      final generateOtpRequestArrange = GenerateOtpRequestModel(
        ipaddress: "127.0.0.1",
        email: "test@example.com",
        mobile: "1234567890",
      );
      //act
      final generateOtpRequest = GenerateOtpRequestModel.fromJson(json);
      //assert
      expect(generateOtpRequest.ipaddress, "127.0.0.1");
      expect(generateOtpRequest.email, "test@example.com");
      expect(generateOtpRequest.mobile, "1234567890");

      expect(generateOtpRequest, equals(generateOtpRequestArrange));
    });

    test("toJson() and fromJson() should be inverses", () {
      final original = GenerateOtpRequestModel(
        ipaddress: "127.0.0.1",
        email: "test@example.com",
        mobile: "1234567890",
      );

      final json = original.toJson();
      final regenerated = GenerateOtpRequestModel.fromJson(json);

      expect(original, regenerated);
    });

    test("Equality comparison should work correctly", () {
      final generateOtpRequest1 = GenerateOtpRequestModel(
        ipaddress: "127.0.0.1",
        email: "test@example.com",
        mobile: "1234567890",
      );

      final generateOtpRequest2 = GenerateOtpRequestModel(
        ipaddress: "127.0.0.1",
        email: "test@example.com",
        mobile: "1234567890",
      );

      final generateOtpRequest3 = GenerateOtpRequestModel(
        ipaddress: "192.168.1.1",
        email: "test2@example.com",
        mobile: "0987654321",
      );

      expect(generateOtpRequest1, equals(generateOtpRequest2));
      expect(
          generateOtpRequest1.hashCode, equals(generateOtpRequest2.hashCode));
      expect(generateOtpRequest1 == generateOtpRequest3, isFalse);
    });
  });
}
