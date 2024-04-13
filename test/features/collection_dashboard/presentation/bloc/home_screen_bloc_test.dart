import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/collection_dashboard/presentation/bloc/home/home_screen_bloc.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/account/utils/allocated_accounts_utils.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/notifications/domain/repositories/notifications_repository.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockUserInfoRepository extends Mock implements UserInfoRepository {}

class MockAllocatedAccountsRepository extends Mock
    implements AllocatedAccountsRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockNotificationRepository extends Mock
    implements NotificationsRepository {}

late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
late MockUserInfoRepository mockUserInfoRepository;
late HomeScreenBloc homeScreenBloc;
late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
late MockNotificationRepository mockNotificationRepository;

void init() {
  mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
  mockUserInfoRepository = MockUserInfoRepository();
  mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
  mockNotificationRepository = MockNotificationRepository();
  homeScreenBloc = HomeScreenBloc(
      networkConnectivityInfo: mockNetworkConnectivityInfo,
      accountListingRepo: mockAllocatedAccountsRepository,
      userInfoRepository: mockUserInfoRepository,
      notificationsRepo: mockNotificationRepository);
}

void main() {
  setUp(() {
    init();
  });

  tearDown(() {
    homeScreenBloc.close();
  });

  List<UserInfoEntity> listUserInfoEntity = [];
  UserInfoEntity userInfoEntity = UserInfoEntity(
      name: "Swapnil",
      branchCode: "HO",
      designationCode: "L4DH",
      empCode: "24004088",
      emailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
      mobileNo: "9678006780");
  listUserInfoEntity.add(userInfoEntity);
  List<AllocatedAccountEntity> listAllocatedAccounts = [];
  AllocatedAccountEntity allocatedAccountEntity = AllocatedAccountEntity(
    accountName: "Balram",
    loanAccountNumber: "LOREM123456354",
    amount: "10000",
    dDate: "23 Sep 2023",
    caseType: CaseType.PD,
    ccReferred: true,
    openingDPD: "10",
    currentDPD: "20",
    riskRatingColor: AllocatedAccountsUtils.getRiskType(
            AllocatedAccountsConstants.kVeryLowRisk)
        .riskTypeColor,
    riskRatingText: AllocatedAccountsUtils.getRiskType(
            AllocatedAccountsConstants.kVeryLowRisk)
        .riskTypeText,
  );
  listAllocatedAccounts.add(allocatedAccountEntity);

  group("HomeScreenBloc", () {
    test("emits HomeScreenLoadedState when HomeSearchIconTapEvent is added",
        () async {
      // Act
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockNotificationRepository.getUnReadNotificationCount())
          .thenAnswer((_) => Future.value(2));

      homeScreenBloc.add(HomeSearchIconTapEvent());
      final expectedStates = [
        HomeScreenCompletedState(status: HomeScreenStatus.initial),
      ];
      expectLater(homeScreenBloc.stream, emitsInOrder(expectedStates));
    });

    test(
        "emits AllocatedAccountsLoadedState when GetLandingCollectionsEvent is added",
        () async {
      // Arrange
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockNotificationRepository.getUnReadNotificationCount())
          .thenAnswer((_) => Future.value(2));

      when(() => mockUserInfoRepository.getUserInfo()).thenAnswer(
        (_) => Future.value(UserInfoEntity(
            name: userInfoEntity.name,
            branchCode: userInfoEntity.branchCode,
            designationCode: userInfoEntity.designationCode,
            emailId: userInfoEntity.emailId,
            mobileNo: userInfoEntity.mobileNo,
            empCode: userInfoEntity.empCode,
            userRole: userInfoEntity.userRole)),
      );

      // Act
      homeScreenBloc.add(GetLandingCollectionsEvent());
      await untilCalled(() => mockUserInfoRepository.getUserInfo());
      // Assert
      verify(() => mockUserInfoRepository.getUserInfo());
    });
  });

  test(
      "emits HomeScreenLoadedState when SearchScreenSearchIconTapEvent is added",
      () async {
    // Arrang
    when(() => mockNetworkConnectivityInfo.isConnected())
        .thenAnswer((_) => Future.value(true));
    when(() => mockNotificationRepository.getUnReadNotificationCount())
        .thenAnswer((_) => Future.value(2));

    when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
        .thenAnswer(
      (_) => Future.value(
        Success(AllocatedAccountDataEntity(listAllocatedAccounts, 1)),
      ),
    );

    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer(
      (_) => Future.value(UserInfoEntity(
          name: userInfoEntity.name,
          branchCode: userInfoEntity.branchCode,
          designationCode: userInfoEntity.designationCode,
          emailId: userInfoEntity.emailId,
          mobileNo: userInfoEntity.mobileNo,
          empCode: userInfoEntity.empCode,
          userRole: userInfoEntity.userRole)),
    );

    // Act
    homeScreenBloc.add(SearchScreenSearchIconTapEvent(searchText: "12345623"));
    await untilCalled(
        () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
    // Assert
    verify(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
  });

  test(
      "emits AllocatedAccountsLoadedState with Allocated Accounts List Empty when GetAllocatedAccountsEvent is added",
      () async {
    // Arrange
    when(() => mockNetworkConnectivityInfo.isConnected())
        .thenAnswer((_) => Future.value(true));
    when(() => mockNotificationRepository.getUnReadNotificationCount())
        .thenAnswer((_) => Future.value(2));

    List<AllocatedAccountEntity> allocatedAccounts = [];
    when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
        .thenAnswer(
      (_) => Future.value(
        Success(AllocatedAccountDataEntity(
          allocatedAccounts,
          10,
        )),
      ),
    );

    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer(
      (_) => Future.value(UserInfoEntity(
          name: userInfoEntity.name,
          branchCode: userInfoEntity.branchCode,
          designationCode: userInfoEntity.designationCode,
          emailId: userInfoEntity.emailId,
          mobileNo: userInfoEntity.mobileNo,
          empCode: userInfoEntity.empCode,
          userRole: userInfoEntity.userRole)),
    );
    // Act
    homeScreenBloc
        .add(SearchScreenSearchIconTapEvent(searchText: "LOREM123456354"));
    await untilCalled(
        () => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
    // Assert
    verify(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()));
  });

  test("Emit Error States Verify when OnSearchIconTapEvent is added", () async {
    when(() => mockNetworkConnectivityInfo.isConnected())
        .thenAnswer((_) => Future.value(true));

    when(() => mockNotificationRepository.getUnReadNotificationCount())
        .thenAnswer((_) => Future.value(2));

    when(() => mockAllocatedAccountsRepository.fetchAllocatedAccounts(any()))
        .thenAnswer((_) => Future.value(
              Fail(ErrorResponse("", [""])),
            ));
    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer(
      (_) => Future.value(UserInfoEntity(
          name: userInfoEntity.name,
          branchCode: userInfoEntity.branchCode,
          designationCode: userInfoEntity.designationCode,
          emailId: userInfoEntity.emailId,
          mobileNo: userInfoEntity.mobileNo,
          empCode: userInfoEntity.empCode,
          userRole: userInfoEntity.userRole)),
    );
    // Act
    homeScreenBloc
        .add(SearchScreenSearchIconTapEvent(searchText: "LOREM123456354"));
    // Create an instance of Failure with the same message.
    final expectedStates = [
      HomeScreenCompletedState(
          listAccounts: [], status: HomeScreenStatus.searchLoading),
    ];
    expectLater(homeScreenBloc.stream, emitsInOrder(expectedStates));
  });
}
