import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/soa/component/bloc/soa_event.dart";
class ConcreteSOAEvent extends SOAEvent {
  const ConcreteSOAEvent(); // Constructor for the concrete subclass

}
void main() {
  group("SOAEvent Tests", () {
    test("GetSOADetailsEvent equality", () {
      final event1 = GetSOADetailsEvent(contractNo: "123", empCode: "456");
      final event2 = GetSOADetailsEvent(contractNo: "123", empCode: "456");
      final event3 = GetSOADetailsEvent(contractNo: "789", empCode: "456");
      expect(event1, equals(event2));
      expect(event1, isNot(equals(event3)));
    });
    test("props should return empty list", () {
      final event = ConcreteSOAEvent(); // Concrete subclass instantiation
      expect(event.props, []);
    });
    test("NoContractExitEvent equality", () {
      final event1 = NoContractExitEvent();
      final event2 = NoContractExitEvent();
      expect(event1, equals(event2));
    });
    test("GetSOADetailsEvent props", () {
      final event = GetSOADetailsEvent(contractNo: "123", empCode: "456");
      expect(event.props, equals(["123", "456"]));
    });
    test("NoContractExitEvent props", () {
      final event = NoContractExitEvent();
      expect(event.props, equals([]));
    });
    test("GetSOADetailsEvent with null values", () {
      final event = GetSOADetailsEvent(contractNo: null, empCode: null);
      expect(event.props, equals([null, null]));
    });
    test("GetSOADetailsEvent with different order of properties", () {
      final event1 = GetSOADetailsEvent(contractNo: "123", empCode: "456");
      final event2 = GetSOADetailsEvent(empCode: "456", contractNo: "123");
      expect(event1, equals(event2));
    });
  });
}