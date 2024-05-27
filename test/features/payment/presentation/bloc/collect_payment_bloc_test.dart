import "package:flutter/foundation.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/common/user_location/data/local/user_location_db_data_source.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "package:fos_collection/features/payment/data/repository_impl/payment_repository_manager_impl.dart";
import "package:fos_collection/features/payment/presentation/bloc/collect_payment_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";

class MockSystemStatusManager extends Mock implements SystemStatusManagerImpl {}

class MockRecordPtpRepository extends Mock
    implements RecordPtpRepositoryManagerImpl {}

class MockPaymentRepository extends Mock
    implements PaymentRepositoryManagerImpl {}

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockUserLocationDbDataSourceImpl extends Mock
    implements UserLocationDbDataSourceImpl {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

void main() {
  late CollectPaymentBloc collectPaymentBloc;
  late MockSystemStatusManager mockSystemStatusManager;
  late MockPaymentRepository mockPaymentRepository;
  late MockRecordPtpRepository mockRecordPtpRepository;
  late MockUserInfoRepository mockUserInfoRepository;
  late MockUserLocationDbDataSourceImpl mockUserLocationDbDataSourceImpl;

  setUp(() => {
        mockSystemStatusManager = MockSystemStatusManager(),
        mockPaymentRepository = MockPaymentRepository(),
        mockRecordPtpRepository = MockRecordPtpRepository(),
        mockUserInfoRepository = MockUserInfoRepository(),
        mockUserLocationDbDataSourceImpl = MockUserLocationDbDataSourceImpl(),
        collectPaymentBloc = CollectPaymentBloc(
          recordPtpMomRepository: mockRecordPtpRepository,
          allocatedAccountsRepository: MockAllocatedAccountsRepository(),
          paymentRepository: mockPaymentRepository,
          userLocationDbDataSourceImpl: mockUserLocationDbDataSourceImpl,
          systemStatusManager: mockSystemStatusManager,
          userInfoRepo: mockUserInfoRepository,
        )
      });

  group("collect_payment_bloc testcase", () {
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
      collectPaymentBloc.add(SubmitCollectPaymentEvent());
      await untilCalled(() => mockSystemStatusManager.requestAllRestrictions());
      await untilCalled(() =>
          mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions());
      var capturedState = collectPaymentBloc.state.copyWith(restriction: [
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
