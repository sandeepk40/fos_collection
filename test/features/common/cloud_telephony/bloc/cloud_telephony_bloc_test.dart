import "package:flutter/foundation.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/entities/call_status_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockOnlineCallRepository extends Mock
    implements OnlineCallRepositoryImpl {}

class MockCallStatusRepository extends Mock
    implements CallStatusRepositoryImpl {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

void main() {
  List<ContactNumberEntity> singleContactNumberEntity = [
    ContactNumberEntity(
        isInvalidContactNumber: false,
        phoneNumber: "9199191919",
        type: "PRIMARYMOBILENO",
        id: 129)
  ];

  List<ContactNumberEntity> singleContactInvalidNumberEntity = [
    ContactNumberEntity(
        isInvalidContactNumber: true,
        phoneNumber: "9199191919",
        type: "PRIMARYMOBILENO",
        id: 129)
  ];

  List<ContactNumberEntity> multipleContactNumberEntity = [
    ContactNumberEntity(
        isInvalidContactNumber: false,
        phoneNumber: "9199191919",
        type: "PRIMARYMOBILENO",
        id: 129),
    ContactNumberEntity(
        isInvalidContactNumber: false,
        phoneNumber: "82383812325",
        type: "ALTMOBILENO",
        id: 130)
  ];
  String agentNumber = "8367771983";
  String customerNumber = "9199191919";
  String callerId = "29918d9b-dc13-4db1-902c-e752d3b663c2";

  void launchUri() {
    MethodChannel("plugins.flutter.io/url_launcher")
        .setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == "launchUrl") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  group("CloudTelephonyBloc", () {
    late CloudTelephonyBloc cloudTelephonyBloc;
    late MockOnlineCallRepository mockOnlineCallRepository;
    late MockCallStatusRepository mockCallStatusRepository;
    late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
    late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;

    setUp(() {
      mockOnlineCallRepository = MockOnlineCallRepository();
      mockCallStatusRepository = MockCallStatusRepository();
      mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
      mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
      launchUri();
      cloudTelephonyBloc = CloudTelephonyBloc(
        onlineCallRepo: mockOnlineCallRepository,
        callStatusRepository: mockCallStatusRepository,
        connectivityInfo: mockNetworkConnectivityInfo,
        allocatedAccountsRepository: mockAllocatedAccountsRepository,
      );
    });

    tearDown(() {
      cloudTelephonyBloc.close();
    });

    test("initial state is correct", () {
      expect(
        cloudTelephonyBloc.state,
        equals(
            CloudTelephonyDataState(status: CloudTelephonyStateStatus.initial)),
      );
    });

    test("CloudTelephonyBloc initializes with provided dependencies", () {
      expect(cloudTelephonyBloc.onlineCallRepository,
          equals(mockOnlineCallRepository));
      expect(cloudTelephonyBloc.callStatusRepository,
          equals(mockCallStatusRepository));
      expect(cloudTelephonyBloc.connectivityInfo,
          equals(mockNetworkConnectivityInfo));
      expect(cloudTelephonyBloc.allocatedAccountsRepository,
          equals(mockAllocatedAccountsRepository));
    });
    //DecideOnlineCallEvent test case
    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with single contact",
        () async {
      // Arrange

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));

      when(() => mockAllocatedAccountsRepository
          .fetchAccountForSelectedHPA("8172928")).thenAnswer(
        (_) => AllocatedAccountEntity(
          clusterId: "",
          customerEmail: "",
          contactNumberList: singleContactNumberEntity,
        ),
      );

      when(() => mockOnlineCallRepository.requestOnlineCall(
          customerNumber: customerNumber, agentNumber: agentNumber)).thenAnswer(
        (_) => Future.value(
          Success(CallStatusEntity(status: "success", callId: callerId)),
        ),
      );

      when(() => mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_) => Future.value(Success(CallStatusEntity(
              status: AllocatedAccountsConstants.kCallStarted,
              message: "STARTED"))));

      loggedInUserMobileNumber = "8367771983";

      // Act
      cloudTelephonyBloc.add(DecideOnlineCallEvent(
          contactNumberEntity: singleContactNumberEntity,
          hpaNumber: "8172928"));

      var callStartedState = cloudTelephonyBloc.state.copyWith(
          status: CloudTelephonyStateStatus.callStarted,
          key: ValueKey(0),
          message: "Call successfully placed",
          callId: callerId);
      var callInProgressState = cloudTelephonyBloc.state.copyWith(
          key: ValueKey(1),
          callId: callerId,
          status: CloudTelephonyStateStatus.callInProgress,
          message: "STARTED");

      final expectedStates = [
        callStartedState,
        callInProgressState,
      ];

      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with single contact invalid",
        () async {
      // Arrange
      loggedInUserMobileNumber = "8367771983";
      when(() => mockAllocatedAccountsRepository
          .fetchAccountForSelectedHPA("8172928")).thenAnswer(
        (_) => AllocatedAccountEntity(
          clusterId: "",
          customerEmail: "",
          contactNumberList: singleContactInvalidNumberEntity,
        ),
      );
      // Act
      cloudTelephonyBloc.add(DecideOnlineCallEvent(
          contactNumberEntity: singleContactInvalidNumberEntity,
          hpaNumber: "8172928"));
      var contactListBottomSheetState = cloudTelephonyBloc.state.copyWith(
          key: ValueKey(0),
          hpaNumber: "8172928",
          contactNumberListEntity: singleContactInvalidNumberEntity,
          status: CloudTelephonyStateStatus.contactListBottomSheet);
      final expectedStates = [contactListBottomSheetState];
      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with single contact with no Agent",
        () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountsRepository
          .fetchAccountForSelectedHPA("8172928")).thenAnswer(
        (_) => AllocatedAccountEntity(
          clusterId: "",
          customerEmail: "",
          contactNumberList: singleContactNumberEntity,
        ),
      );
      loggedInUserMobileNumber = "";

      // Act
      cloudTelephonyBloc.add(DecideOnlineCallEvent(
          contactNumberEntity: singleContactNumberEntity,
          hpaNumber: "8172928"));
      final expectedStates = [
        CloudTelephonyDataState(
            key: ValueKey(0),
            message: noAgentDetailFound,
            status: CloudTelephonyStateStatus.noDataFound),
      ];
      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with empty contact",
        () async {
      // Act
      cloudTelephonyBloc
          .add(DecideOnlineCallEvent(contactNumberEntity: [], hpaNumber: ""));
      final expectedStates = [
        CloudTelephonyDataState(
            key: ValueKey(0), status: CloudTelephonyStateStatus.noDataFound),
      ];
      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with multiple contacts",
        () async {
      // Act
      when(() => mockAllocatedAccountsRepository
          .fetchAccountForSelectedHPA("8172928")).thenAnswer(
        (_) => AllocatedAccountEntity(
          loanAccountNumber: "8172928",
          clusterId: "",
          customerEmail: "",
          contactNumberList: multipleContactNumberEntity,
        ),
      );
      cloudTelephonyBloc.add(DecideOnlineCallEvent(
          contactNumberEntity: multipleContactNumberEntity,
          hpaNumber: "8172928"));
      var contactListBottomSheetState = cloudTelephonyBloc.state.copyWith(
          key: ValueKey(0),
          hpaNumber: "8172928",
          hasMultipleContactNumbers: true,
          contactNumberListEntity: multipleContactNumberEntity,
          status: CloudTelephonyStateStatus.contactListBottomSheet);
      final expectedStates = [
        contactListBottomSheetState,
      ];
      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when OnlineOfflineContactsCallEvent with valid agent number call connected",
        () async {
      // Arrange

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));

      when(() => mockOnlineCallRepository.requestOnlineCall(
          customerNumber: customerNumber, agentNumber: agentNumber)).thenAnswer(
        (_) => Future.value(
          Success(CallStatusEntity(status: "success", callId: callerId)),
        ),
      );

      when(() => mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_) => Future.value(Success(CallStatusEntity(
              status: AllocatedAccountsConstants.kCallStarted,
              message: "STARTED"))));

      loggedInUserMobileNumber = "8367771983";

      // Act
      cloudTelephonyBloc.add(OnlineOfflineContactsCallEvent(
          selectedContactNumber: customerNumber));

      var callStartedState = cloudTelephonyBloc.state.copyWith(
        status: CloudTelephonyStateStatus.callStarted,
        key: ValueKey(0),
        message: "Call successfully placed",
        callId: callerId,
      );
      var callInProgressState = cloudTelephonyBloc.state.copyWith(
          key: ValueKey(1),
          callId: callerId,
          status: CloudTelephonyStateStatus.callInProgress,
          message: "STARTED");

      final expectedStates = [
        callStartedState,
        callInProgressState,
      ];

      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when OnlineOfflineContactsCallEvent with valid agent number call not connected",
        () async {
      // Arrange

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));

      when(() => mockOnlineCallRepository.requestOnlineCall(
          customerNumber: customerNumber, agentNumber: agentNumber)).thenAnswer(
        (_) => Future.value(
          Success(CallStatusEntity(status: "Not Connected", callId: callerId)),
        ),
      );

      when(() => mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_) => Future.value(Success(CallStatusEntity(
              status: AllocatedAccountsConstants.kCallStarted,
              message: "Not Connected"))));

      loggedInUserMobileNumber = "8367771983";

      // Act
      cloudTelephonyBloc.add(OnlineOfflineContactsCallEvent(
          selectedContactNumber: customerNumber));

      var callStartedState = cloudTelephonyBloc.state.copyWith(
        status: CloudTelephonyStateStatus.callStarted,
        key: ValueKey(0),
        message: "Call successfully placed",
        callId: callerId,
      );
      var callInProgressState = cloudTelephonyBloc.state.copyWith(
          key: ValueKey(1),
          callId: callerId,
          status: CloudTelephonyStateStatus.callInProgress,
          message: "Not Connected");

      final expectedStates = [
        callStartedState,
        callInProgressState,
      ];

      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when OnlineOfflineContactsCallEvent with valid agent number call failed",
        () async {
      // Arrange

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));

      when(() => mockOnlineCallRepository.requestOnlineCall(
              customerNumber: customerNumber, agentNumber: agentNumber))
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", [""]))));

      loggedInUserMobileNumber = "8367771983";

      // Act
      cloudTelephonyBloc.add(OnlineOfflineContactsCallEvent(
          selectedContactNumber: customerNumber));

      var callFailedState = cloudTelephonyBloc.state.copyWith(
        key: ValueKey(0),
        message: "Something went wrong !...",
        status: CloudTelephonyStateStatus.noDataFound,
      );

      final expectedStates = [
        callFailedState,
      ];

      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });
    test(
        "Bloc States Verify when OnlineOfflineContactsCallEvent with invalid agent number",
        () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      loggedInUserMobileNumber = "";

      // Act
      cloudTelephonyBloc.add(OnlineOfflineContactsCallEvent(
          selectedContactNumber: customerNumber));
      final expectedStates = [
        CloudTelephonyDataState(
            key: ValueKey(0),
            message: "Agent mobile number is not found. Please check.",
            status: CloudTelephonyStateStatus.noDataFound),
      ];
      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    //OnlineCallStatusEvent test case
    test(
        "Bloc States Verify when OnlineCallStatusEvent when call status is in progress",
        () async {
      // Arrange

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));

      when(() => mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_) => Future.value(Success(CallStatusEntity(
              status: AllocatedAccountsConstants.kCallStarted,
              message: "STARTED"))));

      loggedInUserMobileNumber = "8367771983";

      // Act
      cloudTelephonyBloc.add(OnlineCallStatusEvent(callerId: callerId));

      var callInProgressState = cloudTelephonyBloc.state.copyWith(
          key: ValueKey(0),
          status: CloudTelephonyStateStatus.callInProgress,
          message: "STARTED");

      final expectedStates = [
        callInProgressState,
      ];

      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });
    test(
        "Bloc States Verify when OnlineCallStatusEvent when call status is Completed",
        () async {
      // Arrange

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));

      when(() => mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_) => Future.value(Success(CallStatusEntity(
              status: AllocatedAccountsConstants.kCallCompleted,
              message: "COMPLETED"))));

      loggedInUserMobileNumber = "8367771983";

      // Act
      cloudTelephonyBloc.add(OnlineCallStatusEvent(callerId: callerId));

      var callCompletedState = cloudTelephonyBloc.state.copyWith(
          key: ValueKey(0),
          status: CloudTelephonyStateStatus.callCompleted,
          message: "COMPLETED");

      final expectedStates = [
        callCompletedState,
      ];

      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });
    test(
        "Bloc States Verify when OnlineCallStatusEvent when call status is failed",
        () async {
      // Arrange

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));

      when(() => mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_) => Future.value(Fail(ErrorResponse("", [""]))));

      loggedInUserMobileNumber = "8367771983";

      // Act
      cloudTelephonyBloc.add(OnlineCallStatusEvent(callerId: callerId));

      var callFailedState = cloudTelephonyBloc.state.copyWith(
        key: ValueKey(0),
        message: "Something went wrong !...",
        status: CloudTelephonyStateStatus.callStatusFailure,
      );

      final expectedStates = [
        callFailedState,
      ];

      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallForLinkedLoanEvent is added with single contact",
        () async {
      // Arrange

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));

      when(() => mockAllocatedAccountsRepository
          .fetchAccountForSelectedHPA("8172928")).thenAnswer(
        (_) => AllocatedAccountEntity(
          clusterId: "",
          customerEmail: "",
          contactNumberList: singleContactNumberEntity,
        ),
      );

      when(() => mockOnlineCallRepository.requestOnlineCall(
          customerNumber: customerNumber, agentNumber: agentNumber)).thenAnswer(
        (_) => Future.value(
          Success(CallStatusEntity(status: "success", callId: callerId)),
        ),
      );

      when(() => mockCallStatusRepository.getCallStatus(callerId: callerId))
          .thenAnswer((_) => Future.value(Success(CallStatusEntity(
              status: AllocatedAccountsConstants.kCallStarted,
              message: "STARTED"))));

      loggedInUserMobileNumber = "8367771983";

      // Act
      cloudTelephonyBloc.add(DecideOnlineCallForLinkedLoanEvent(
          contactNumberEntity: singleContactNumberEntity,
          hpaNumber: "8172928"));

      var callStartedState = cloudTelephonyBloc.state.copyWith(
          status: CloudTelephonyStateStatus.callStarted,
          key: ValueKey(0),
          message: "Call successfully placed",
          callId: callerId);
      var callInProgressState = cloudTelephonyBloc.state.copyWith(
          key: ValueKey(1),
          callId: callerId,
          status: CloudTelephonyStateStatus.callInProgress,
          message: "STARTED");

      final expectedStates = [
        callStartedState,
        callInProgressState,
      ];

      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with single contact invalid",
        () async {
      // Arrange
      loggedInUserMobileNumber = "8367771983";
      when(() => mockAllocatedAccountsRepository
          .fetchAccountForSelectedHPA("8172928")).thenAnswer(
        (_) => AllocatedAccountEntity(
          clusterId: "",
          customerEmail: "",
          contactNumberList: singleContactInvalidNumberEntity,
        ),
      );
      // Act
      cloudTelephonyBloc.add(DecideOnlineCallForLinkedLoanEvent(
          contactNumberEntity: singleContactInvalidNumberEntity,
          hpaNumber: "8172928"));
      var contactListBottomSheetState = cloudTelephonyBloc.state.copyWith(
          key: ValueKey(0),
          hpaNumber: "8172928",
          contactNumberListEntity: singleContactInvalidNumberEntity,
          status: CloudTelephonyStateStatus.contactListBottomSheet);
      final expectedStates = [contactListBottomSheetState];
      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with single contact with no Agent",
        () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountsRepository
          .fetchAccountForSelectedHPA("8172928")).thenAnswer(
        (_) => AllocatedAccountEntity(
          clusterId: "",
          customerEmail: "",
          contactNumberList: singleContactNumberEntity,
        ),
      );
      loggedInUserMobileNumber = "";

      // Act
      cloudTelephonyBloc.add(DecideOnlineCallForLinkedLoanEvent(
          contactNumberEntity: singleContactNumberEntity,
          hpaNumber: "8172928"));
      final expectedStates = [
        CloudTelephonyDataState(
            key: ValueKey(0),
            message: noAgentDetailFound,
            status: CloudTelephonyStateStatus.noDataFound),
      ];
      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with empty contact",
        () async {
      // Act
      cloudTelephonyBloc.add(DecideOnlineCallForLinkedLoanEvent(
          contactNumberEntity: [], hpaNumber: ""));
      final expectedStates = [
        CloudTelephonyDataState(
            key: ValueKey(0), status: CloudTelephonyStateStatus.noDataFound),
      ];
      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "Bloc States Verify when DecideOnlineCallEvent is added with multiple contacts",
        () async {
      // Act
      when(() => mockAllocatedAccountsRepository
          .fetchAccountForSelectedHPA("8172928")).thenAnswer(
        (_) => AllocatedAccountEntity(
          loanAccountNumber: "8172928",
          clusterId: "",
          customerEmail: "",
          contactNumberList: multipleContactNumberEntity,
        ),
      );
      cloudTelephonyBloc.add(DecideOnlineCallForLinkedLoanEvent(
          contactNumberEntity: multipleContactNumberEntity,
          hpaNumber: "8172928"));
      var contactListBottomSheetState = cloudTelephonyBloc.state.copyWith(
          key: ValueKey(0),
          hpaNumber: "8172928",
          hasMultipleContactNumbers: true,
          contactNumberListEntity: multipleContactNumberEntity,
          status: CloudTelephonyStateStatus.contactListBottomSheet);
      final expectedStates = [
        contactListBottomSheetState,
      ];
      expectLater(cloudTelephonyBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
