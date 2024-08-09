import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/utils/ticker.dart";
import "package:fos_collection/features/add_contact/add_number/data/repository_imp/generate_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/verify_number/data/repository_imp/re_generate_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/verify_number/data/repository_imp/verify_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/verify_number/presentation/bloc/verify_otp_bloc.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/add_address/data/repository_impl/add_address_repository_impl.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

class MockVerifyOtpRepository extends Mock implements VerifyOtpRepositoryImpl {}

class MockReGenerateOtpRepository extends Mock
    implements RegenerateOtpRepositoryImpl {}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSourceImpl {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockTicker extends Mock implements Ticker {}

class MockAddAddressRepository extends Mock
    implements AddAddressRepositoryImpl {}

class MockGenerateOtpRepository extends Mock
    implements GenerateOtpRepositoryImpl {}

void main() {
  group("VerifyOtpBloc", () {
    late VerifyOtpBloc verifyOtpBloc;
    late MockVerifyOtpRepository mockVerifyOtpRepository;
    late MockReGenerateOtpRepository mockReGenerateOtpRepository;
    late MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource;
    late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
    late Ticker mockTicker;
    late MockAddAddressRepository mockAddAddressRepository;
    late MockGenerateOtpRepository mockGenerateOtpRepository;

    List<AllocatedAccountEntity> getAllocatedAccounts() {
      return [AllocatedAccountEntity(), AllocatedAccountEntity()];
    }

    setUp(() {
      mockVerifyOtpRepository = MockVerifyOtpRepository();
      mockReGenerateOtpRepository = MockReGenerateOtpRepository();
      mockAllocatedAccountSyncDBSource = MockAllocatedAccountSyncDBSource();
      mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
      mockTicker = MockTicker();
      mockAddAddressRepository = MockAddAddressRepository();
      mockGenerateOtpRepository = MockGenerateOtpRepository();

      verifyOtpBloc = VerifyOtpBloc(
          verifyOtpRepository: mockVerifyOtpRepository,
          reGenerateOtpRepository: mockReGenerateOtpRepository,
          allocatedAccountSyncDBSource: mockAllocatedAccountSyncDBSource,
          ticker: mockTicker,
          connectivityInfo: mockNetworkConnectivityInfo,
          addAddressRepository: mockAddAddressRepository,
          generateOtpRepository: mockGenerateOtpRepository);
      kOTPExpiryDuration = 300;
    });
    test("Initial state should be correct", () {
      expect(verifyOtpBloc.state, isA<VerifyOtpDataState>());
      expect(verifyOtpBloc.count, equals(0));
    });
    test("Start timer when OnOtpStartTimer event is dispatched", () async {
      /*   final initiaLState = verifyOtpBloc.state.copyWith(
          key: 1, otpExpiryDurationMinute: 1, otpExpiryDurationSecond: 29);

      final finaLState = verifyOtpBloc.state.copyWith(
          key: 2, isOtpResend:true);
      final expectedStates = [
        initiaLState,
        finaLState,
      ];
      verifyOtpBloc.resendOptionTime=89;*/

      when(() => mockTicker.tick(ticks: kOTPExpiryDuration))
          .thenAnswer((_) => Stream<int>.value(90));

      verifyOtpBloc.add(OnOtpStartTimer());
      await Future.delayed(Duration.zero);
      verify(() => mockTicker.tick(ticks: kOTPExpiryDuration));
      // expectLater(verifyOtpBloc.stream, emitsInOrder(expectedStates));
    });

/*    test("Verify OTP successfully", () async {
      // Mock the behavior of the repository
      when(() => mockVerifyOtpRepository.requestVerifyOtp(
          customerNumber: any(named: "customerNumber"), ipAddress: any(named: "ipAddress")))
          .thenAnswer((_) async => Success<VerifyOtpEntity>(VerifyOtpEntity()));

      verifyOtpBloc.add(OnVerifyOtpForPrimaryNo(mobileNumber: "1234567890"));
      await expectLater(
        verifyOtpBloc,
        emitsInOrder([
          // Expected state with loader
          emits(isA<VerifyOtpDataState>().having(
                (state) => state.isShowLoader,
            "isShowLoader",
            true,
          )),
          // Expected state after OTP verification
          emits(isA<VerifyOtpDataState>().having(
                (state) => state.isPrimaryOtpVerified,
            "isPrimaryOtpVerified",
            true,
          )),
        ]),
      );
    });*/

    tearDown(() {
      verifyOtpBloc.close();
    });
  });
}
