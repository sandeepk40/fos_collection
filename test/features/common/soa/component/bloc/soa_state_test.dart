import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/soa/component/bloc/soa_state.dart";
class ConcreteSOAState extends SOAState {
  const ConcreteSOAState(); // Constructor for the concrete subclass

}
void main() {
  group("SOAState Tests", () {
    test("SOADataState equality", () {
      final state1 = SOADataState(status: SOAStatus.success, filePath: "file1");
      final state2 = SOADataState(status: SOAStatus.success, filePath: "file1");
      final state3 = SOADataState(status: SOAStatus.failure, filePath: "file2");
      expect(state1, equals(state2));
      expect(state1, isNot(equals(state3)));
    });
    test("SOADataState props", () {
      final state = SOADataState(status: SOAStatus.loading, filePath: "file");
      expect(state.props, equals([SOAStatus.loading, "file"]));
    });
    test("SOADataState with null values", () {
      final state = SOADataState(status: SOAStatus.none, filePath: null);
      expect(state.props, equals([SOAStatus.none, null]));
    });
    test("SOADataState copyWith", () {
      final state1 = SOADataState(status: SOAStatus.initial, filePath: "file1");
      final state2 = state1.copyWith(status: SOAStatus.loading);
      expect(state2, equals(SOADataState(status: SOAStatus.loading, filePath: "file1")));
    });

    test("props should return empty list", () {
      final state = ConcreteSOAState(); // Concrete subclass instantiation
      expect(state.props, []);
    });

  });
}
