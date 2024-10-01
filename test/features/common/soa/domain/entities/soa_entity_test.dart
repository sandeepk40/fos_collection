import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/soa/domain/entities/soa_entity.dart";

void main() {
  group("SOAEntity Tests", () {
    test("SOAEntity equality", () {
      final entity1 = SOAEntity(
          imageurl: "url1", contractNo: "123", dateOfGen: "2024-04-23");
      final entity2 = SOAEntity(
          imageurl: "url1", contractNo: "123", dateOfGen: "2024-04-23");
      final entity3 = SOAEntity(
          imageurl: "url2", contractNo: "456", dateOfGen: "2024-04-24");
      expect(entity1, equals(entity2));
      expect(entity1, isNot(equals(entity3)));
    });
    test("SOAEntity props", () {
      final entity = SOAEntity(
          imageurl: "url", contractNo: "123", dateOfGen: "2024-04-23");
      expect(entity.props, equals(["123", "url", "2024-04-23"]));
    });
    test("SOAEntity with null values", () {
      final entity = SOAEntity();
      expect(entity.props, equals([null, null, null]));
    });
    test("SOAEntity with different order of properties", () {
      final entity1 = SOAEntity(
          imageurl: "url1", contractNo: "123", dateOfGen: "2024-04-23");
      final entity2 = SOAEntity(
          contractNo: "123", imageurl: "url1", dateOfGen: "2024-04-23");
      expect(entity1, equals(entity2));
    });
  });
}
