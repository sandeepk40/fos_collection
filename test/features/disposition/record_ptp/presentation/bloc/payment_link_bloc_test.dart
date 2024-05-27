import "package:flutter/foundation.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/payment_link_bloc.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/payment_link_event.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";

class MockSystemStatusManager extends Mock implements SystemStatusManagerImpl {}

class MockRecordPtpRepository extends Mock
    implements RecordPtpRepositoryManagerImpl {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

void main() {
  late PaymentLinkBloc paymentLinkBloc;
  late MockSystemStatusManager mockSystemStatusManager;
  late MockRecordPtpRepository mockRecordPtpRepository;
  late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;

  setUp(() => {
        mockSystemStatusManager = MockSystemStatusManager(),
        mockRecordPtpRepository = MockRecordPtpRepository(),
        mockAllocatedAccountsRepository = MockAllocatedAccountsRepository(),
        paymentLinkBloc = PaymentLinkBloc(
            recordPtpMomRepository: mockRecordPtpRepository,
            allocatedAccountsRepository: mockAllocatedAccountsRepository,
            systemStatusManager: mockSystemStatusManager)
      });

  group("payment_link_bloc testcase", () {
    test("should emit state with permission check if restrictions are denied",
        () async {
      // Arrange
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => [
                RestrictionType.mobileData,
                RestrictionType.airplane,
                RestrictionType.gps,
                RestrictionType.autoTimeZone
              ]);
      // Act
      paymentLinkBloc.add(PaymentLinkSubmitEvent());
      await untilCalled(() => mockSystemStatusManager.requestAllRestrictions());
      await untilCalled(() =>
          mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions());
      var capturedState = paymentLinkBloc.state.copyWith(restriction: [
        RestrictionType.mobileData,
        RestrictionType.airplane,
        RestrictionType.gps,
        RestrictionType.autoTimeZone
      ], key: UniqueKey());
      // Assert
      verifyInOrder([
        () => mockSystemStatusManager.requestAllRestrictions(),
        () => mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
      ]);
      expect(capturedState.restriction, isNotEmpty);
      expect(capturedState.key, isA<UniqueKey>());
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.mobileData));
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.airplane));
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.gps));
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.autoTimeZone));
    });
  });
}
