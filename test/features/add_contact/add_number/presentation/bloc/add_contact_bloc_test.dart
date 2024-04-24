import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/core/utils/ip_address.dart";
import "package:fos_collection/features/add_contact/add_number/data/repository_imp/generate_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/add_number/domain/entities/add_contact_entity.dart";
import "package:fos_collection/features/add_contact/add_number/domain/entities/generate_otp_entity.dart";
import "package:fos_collection/features/add_contact/add_number/domain/repositories/generate_otp_repository.dart";
import "package:fos_collection/features/add_contact/add_number/presentation/bloc/add_contact_bloc.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockGenerateOtpRepository extends Mock
    implements GenerateOtpRepositoryImpl {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepositoryImpl {}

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
  group("AddContactBloc", () {
    late AddContactBloc addContactBloc;
    late MockGenerateOtpRepository mockGenerateOtpRepository;
    late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
    late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
    //late MockIpAddress mockIpAddress;

    List<AllocatedAccountEntity> getAllocatedAccounts() {
      return [AllocatedAccountEntity(), AllocatedAccountEntity()];
    }

    setUp(() {
      mockGenerateOtpRepository = MockGenerateOtpRepository();
      mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
      mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
      //mockIpAddress=MockIpAddress();

      addContactBloc = AddContactBloc(
          generateOtpRepository: mockGenerateOtpRepository,
          allocatedAccountsRepository: mockAllocatedAccountsRepository,
          connectivityInfo: mockNetworkConnectivityInfo);
    });

    test("initial state is correct", () {
      expect(addContactBloc.state,
          addContactBloc.state.copyWith(status: AddContactStatus.none));
    });

  /*  test("emits correct state when OnNumberUpdated event is added", () {
      // Arrange
      final expectedState = addContactBloc.state.copyWith(
          data: AddContactEntity(
              mobileNumber: "8368771983", isSubmitEnabled: false),
          isNumberDuplicate: false,
          key: 1);

      addContactBloc.add(OnNumberUpdated(number: "8368771983"));

      // Act & Assert
      expectLater(addContactBloc.stream, emitsInOrder([expectedState]));
    });*/

    test(
        "emits correct state when OnVerifyEvent event is added and mobile number is duplicate",
        () {
      // Arrange
      var data = AddContactEntity(mobileNumber: "8368771983");
      final expectedState = addContactBloc.state.copyWith(
        isNumberDuplicate: true,
        data: data,
        isShowLoader: false,
        alert: AddContactAlert.noValidNumber,
        key: 1,
      );
      addContactBloc.data = data;
      addContactBloc
          .add(OnVerifyEvent(contactNumberList: singleContactNumberEntity));

      // Act & Assert
      expectLater(addContactBloc.stream, emitsInOrder([expectedState]));
    });

    test(
        "emits correct state when OnVerifyEvent event is added and list is null",
        () {
      // Arrange
      var data = AddContactEntity(mobileNumber: "8368771983");
      final expectedState = addContactBloc.state.copyWith(
        data: data,
        isShowLoader: false,
        isNumberDuplicate: true,
        alert: AddContactAlert.noValidNumber,
        key: 1,
      );
      addContactBloc.data = data;
      addContactBloc.add(OnVerifyEvent(contactNumberList: []));

      // Act & Assert
      expectLater(addContactBloc.stream, emitsInOrder([expectedState]));
    });

    test(
        "emits correct state when OnVerifyEvent event is added and generate otp- Success",
        () async {
      // Arrange
      var data = AddContactEntity(mobileNumber: "8368771982");
      addContactBloc.data = data;

      when(() => mockGenerateOtpRepository.requestGenerateOtp(
          customerNumber: "8368771982",
          ipAddress: any(named: "ipAddress"))).thenAnswer(
        (_) => Future.value(
          Success(
              GenerateOtpEntity(status: "success", message: "otp generated")),
        ),
      );

      // Act
      addContactBloc
          .add(OnVerifyEvent(contactNumberList: singleContactNumberEntity));

      var loadingState =
          addContactBloc.state.copyWith(key: 1, data: data, isShowLoader: true);
      var successState = addContactBloc.state.copyWith(
          key: 2,
          data: data,
          isShowLoader: false,
          status: AddContactStatus.success);

      final expectedStates = [
        loadingState,
        successState,
      ];

      // Assert
      expectLater(addContactBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits correct state when OnVerifyEvent event is added and generate otp- failure",
        () async {
      // Arrange
      var data = AddContactEntity(mobileNumber: "8368771982");
      addContactBloc.data = data;

      when(() => mockGenerateOtpRepository.requestGenerateOtp(
          customerNumber: "8368771982",
          ipAddress: any(named: "ipAddress"))).thenAnswer(
        (_) => Future.value(Fail(ErrorResponse("", [""]))),
      );

      // Act
      addContactBloc
          .add(OnVerifyEvent(contactNumberList: singleContactNumberEntity));

      var loadingState =
          addContactBloc.state.copyWith(key: 1, data: data, isShowLoader: true);
      var failureState = addContactBloc.state.copyWith(
          key: 2,
          data: data,
          isShowLoader: false,
          toastMessage: AddContactToastMessage.failure);

      final expectedStates = [
        loadingState,
        failureState,
      ];

      // Assert
      expectLater(addContactBloc.stream, emitsInOrder(expectedStates));
    });

    test("emits HpaSearchDataState", () async {
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity(getAllocatedAccounts(), 2)),
        ),
      );
      // Act
      addContactBloc.add(OnHpaNumberSearchEvent());
      await untilCalled(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
      // Assert
      verify(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
    });

    test("emits HpaSearchDataState", () async {
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer(
        (_) => Future.value(
          Success(AllocatedAccountDataEntity([], 0)),
        ),
      );
      // Act
      addContactBloc.add(OnHpaNumberSearchEvent());
      await untilCalled(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
      // Assert
      verify(
          () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
    });

  /*  test("Emit Error States Verify when _onApplyFilterDataUpdateEvent is added",
        () async {
      when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
          .thenAnswer((_) => Future.value(
                Fail(ErrorResponse("", [""])),
              ));
      var data = AddContactEntity(mobileNumber: "8368771982");
      addContactBloc.data = data;

      // Act
      addContactBloc.add(OnHpaNumberSearchEvent());

      // Create an instance of Failure with the same message.
      var failureState = addContactBloc.state.copyWith(
          key: 2,
          data: data,
          isShowLoader: false,
          toastMessage: AddContactToastMessage.failure);
      final expectedStates = [failureState];
      expectLater(addContactBloc.stream, emitsInOrder(expectedStates));
    });*/

    tearDown(() {
      addContactBloc.close();
    });
  });
}
