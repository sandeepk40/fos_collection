import "package:fos_collection/features/common/collection_summary/domain/model/json_date_time_converter.dart";
import "package:test/test.dart";


void main() {
  group("DateTimeConverter", () {
    final converter = DateTimeConverter();

    test("fromJson should convert String to DateTime", () {
      final dateTimeString = "2024-04-17 11:52:00";
      final dateTime = converter.fromJson(dateTimeString);

      expect(dateTime, isA<DateTime>());
      expect(dateTime?.year, equals(2024));
      expect(dateTime?.month, equals(04));
      expect(dateTime?.day, equals(17));
      expect(dateTime?.hour, equals(11));
      expect(dateTime?.minute, equals(52));
      expect(dateTime?.second, equals(00));
    });

    test("toJson should convert DateTime to String", () {
      final dateTime = DateTime(2024, 04, 17, 11, 52, 0);
      final dateTimeString = converter.toJson(dateTime);

      expect(dateTimeString, equals("2024-04-17 11:52:00.000"));
    });
  });
}
