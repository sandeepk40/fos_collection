import "package:fos_collection/features/add_contact/verify_number/data/datasource/remote/add_contact_api.dart";
import "package:fos_collection/features/add_contact/verify_number/data/repository_imp/add_contact_repository_impl.dart";
import "package:fos_collection/features/add_contact/verify_number/domain/repositories/add_contact_repository.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart" as result_common;
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/add_contact/add_number/data/datasource/remote/generate_otp_api.dart";
import "package:fos_collection/features/add_contact/add_number/data/model/generate_otp_request_model.dart";
import "package:fos_collection/features/add_contact/add_number/data/model/generate_otp_response_model.dart";
import "package:fos_collection/features/add_contact/add_number/data/repository_imp/generate_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/add_number/domain/entities/generate_otp_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockAddContactApi  extends Mock implements AddContactApi  {}

void main() {
  late AddContactRepository repository;
  late MockNetworkConnectivityInfo mockNetworkInfo;
  late MockAddContactApi mockAddContactApi;

  setUp(() {
    mockNetworkInfo = MockNetworkConnectivityInfo();
    mockAddContactApi = MockAddContactApi();
    repository = AddContactRepositoryImpl(
        networkInfo: mockNetworkInfo, addContactApi: mockAddContactApi);
  });

  group("requestGenerateOtp", () {
    test("Network Status when connected", () async {
      when(() => mockNetworkInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkInfo.isConnected();
      //assert
      expect(result, equals(true));
    });

    test("Network Status when not connected", () async {
      when(() => mockNetworkInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      final result = await mockNetworkInfo.isConnected();
      //Assert
      expect(result, equals(false));
    });


  });
}
