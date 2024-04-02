import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/data/model/online_call_model/online_call_request_model.dart";

void main() {
  group("OnlineCallRequestModel Tests", () {
    test("Valid JSON Serialization", () {
      final model =
          OnlineCallRequestModel(agentNumber: "123", customerNumber: "456");
      final json = model.toJson();
      expect(json["agent_number"], equals("123"));
      expect(json["customer_number"], equals("456"));
    });
    test("Valid JSON Deserialization", () {
      final json = {"agent_number": "123", "customer_number": "456"};
      final model = OnlineCallRequestModel.fromJson(json);
      expect(model.agentNumber, equals("123"));
      expect(model.customerNumber, equals("456"));
    });
    test("Equatable - Equal Objects", () {
      final model1 =
          OnlineCallRequestModel(agentNumber: "123", customerNumber: "456");
      final model2 =
          OnlineCallRequestModel(agentNumber: "123", customerNumber: "456");
      expect(model1, equals(model2));
    });
    test("Equatable - Different Objects", () {
      final model1 =
          OnlineCallRequestModel(agentNumber: "123", customerNumber: "456");
      final model2 =
          OnlineCallRequestModel(agentNumber: "789", customerNumber: "456");
      expect(model1, isNot(equals(model2)));
    });
    test("Constructor", () {
      final model =
          OnlineCallRequestModel(agentNumber: "123", customerNumber: "456");
      expect(model.agentNumber, equals("123"));
      expect(model.customerNumber, equals("456"));
    });
  });
}
