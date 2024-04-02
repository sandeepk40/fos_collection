import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_response_model.dart";
import "package:network/endpoints/common/error_response.dart";

void main() {
  group("OnlineCallResponseModel Tests", () {
    test("Valid JSON Serialization", () {
      final model = OnlineCallResponseModel(
          status: "failure",
          data: Data(message: "Hello", status: "OK", call_id: "123"),
          errorResponse: ErrorResponse("FOS21001", ["Error message"]));
      final json = model.toJson();
      expect(json["status"], equals("failure"));
    });
    test("Valid JSON Deserialization", () {
      final json = {
        "status": "success",
        "data": {"message": "Hello", "status": "OK", "call_id": "123"},
        "errorResponse": null
      };
      final model = OnlineCallResponseModel.fromJson(json);
      expect(model.status, equals("success"));
      expect(model.data!.message, equals("Hello"));
      expect(model.data!.status, equals("OK"));
      expect(model.data!.call_id, equals("123"));
      expect(model.errorResponse, isNull);
    });
    test("Constructor", () {
      final model = OnlineCallResponseModel(
          status: "success",
          data: Data(message: "Hello", status: "OK", call_id: "123"),
          errorResponse: null);
      expect(model.status, equals("success"));
      expect(model.data!.message, equals("Hello"));
      expect(model.data!.status, equals("OK"));
      expect(model.data!.call_id, equals("123"));
      expect(model.errorResponse, isNull);
    });
  });
  group("Data Tests", () {
    test("Valid JSON Serialization", () {
      final data = Data(message: "Hello", status: "OK", call_id: "123");
      final json = data.toJson();
      expect(json["message"], equals("Hello"));
      expect(json["status"], equals("OK"));
      expect(json["call_id"], equals("123"));
    });
    test("Valid JSON Deserialization", () {
      final json = {"message": "Hello", "status": "OK", "call_id": "123"};
      final data = Data.fromJson(json);
      expect(data.message, equals("Hello"));
      expect(data.status, equals("OK"));
      expect(data.call_id, equals("123"));
    });
    test("Constructor", () {
      final data = Data(message: "Hello", status: "OK", call_id: "123");
      expect(data.message, equals("Hello"));
      expect(data.status, equals("OK"));
      expect(data.call_id, equals("123"));
    });
  });
}
