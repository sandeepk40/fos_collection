import "package:database/collection/data_sync/allocated_accountsync_db_source_impl.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/core/utils/ip_address.dart";
import "package:fos_collection/features/add_contact/add_number/data/repository_imp/generate_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/add_number/domain/entities/add_contact_entity.dart";
import "package:fos_collection/features/add_contact/add_number/domain/entities/generate_otp_entity.dart";
import "package:fos_collection/features/add_contact/add_number/domain/repositories/generate_otp_repository.dart";
import "package:fos_collection/features/add_contact/add_number/presentation/bloc/add_contact_bloc.dart";
import "package:fos_collection/features/add_contact/verify_number/data/repository_imp/add_contact_repository_impl.dart";
import "package:fos_collection/features/add_contact/verify_number/data/repository_imp/re_generate_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/verify_number/data/repository_imp/verify_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/verify_number/presentation/bloc/verify_otp_bloc.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockVerifyOtpRepository extends Mock
    implements VerifyOtpRepositoryImpl {}

class MockReGenerateOtpRepository extends Mock
    implements ReGenerateOtpRepositoryImpl {}

class MockAddContactRepository extends Mock
    implements AddContactRepositoryImpl {}

class MockAllocatedAccountSyncDBSource extends Mock
    implements AllocatedAccountSyncDBSourceImpl {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}
//class MockIpAddress extends Mock implements IpAddress {}

/*class MockIpAddressProvider extends Mock implements IpAddressProvider {
  @override
  Future<String> getIpAddress() async {
    return "192.168.0.1";
  }
}*/

void main() {
  List<ContactNumberEntity> singleContactNumberEntity = [
    ContactNumberEntity(
        isInvalidContactNumber: false,
        phoneNumber: "8368771983",
        type: "PRIMARYMOBILENO",
        id: 129)
  ];
  group("VerifyOtpBloc", () {
    late VerifyOtpBloc verifyOtpBloc;
    late MockVerifyOtpRepository mockVerifyOtpRepository;
    late MockReGenerateOtpRepository mockReGenerateOtpRepository;
    late MockAddContactRepository mockAddContactRepository;
    late MockAllocatedAccountSyncDBSource mockAllocatedAccountSyncDBSource;
    late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
    //late MockIpAddress mockIpAddress;

    List<AllocatedAccountEntity> getAllocatedAccounts() {
      return [AllocatedAccountEntity(), AllocatedAccountEntity()];
    }

    setUp(() {
      mockVerifyOtpRepository = MockVerifyOtpRepository();
      mockReGenerateOtpRepository = MockReGenerateOtpRepository();
      mockAddContactRepository = MockAddContactRepository();
      mockAllocatedAccountSyncDBSource = MockAllocatedAccountSyncDBSource();
      mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
      //mockIpAddress=MockIpAddress();

      verifyOtpBloc = VerifyOtpBloc(
          verifyOtpRepository: mockVerifyOtpRepository,
          reGenerateOtpRepository: mockReGenerateOtpRepository,
          addContactRepository: mockAddContactRepository,
          allocatedAccountSyncDBSource: mockAllocatedAccountSyncDBSource,
          connectivityInfo: mockNetworkConnectivityInfo);
    });



    tearDown(() {
      verifyOtpBloc.close();
    });
  });
}
