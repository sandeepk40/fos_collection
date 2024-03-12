import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";

class MockSystemStatusManager extends Mock implements SystemStatusManager {
  @override
  Future<void> requestAllRestrictions() {
    return Future.value();
  }

  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [];
  }
}

class MockSystemStatusErrorManager extends Mock implements SystemStatusManager {
  @override
  Future<void> requestAllRestrictions() {
    return Future.value();
  }

  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [RestrictionType.gps];
  }
}

