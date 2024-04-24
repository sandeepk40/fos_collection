import "package:fos_collection/features/common/collection_summary/domain/sync_status.dart";
import "package:test/test.dart";


void main() {
  group("SyncStatus Enum", () {
    test("Check SyncStatus values", () {
      expect(SyncStatus.inProgress, equals(SyncStatus.values[0]));
      expect(SyncStatus.Success, equals(SyncStatus.values[1]));
      expect(SyncStatus.failed, equals(SyncStatus.values[2]));
      expect(SyncStatus.none, equals(SyncStatus.values[3]));
    });

    test("Check SyncStatus toString()", () {
      expect(SyncStatus.inProgress.toString(), equals("SyncStatus.inProgress"));
      expect(SyncStatus.Success.toString(), equals("SyncStatus.Success"));
      expect(SyncStatus.failed.toString(), equals("SyncStatus.failed"));
      expect(SyncStatus.none.toString(), equals("SyncStatus.none"));
    });

    test("Check SyncStatus index", () {
      expect(SyncStatus.inProgress.index, equals(0));
      expect(SyncStatus.Success.index, equals(1));
      expect(SyncStatus.failed.index, equals(2));
      expect(SyncStatus.none.index, equals(3));
    });
  });
}
