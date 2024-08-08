import "package:flutter_test/flutter_test.dart";
import "package:flutter/services.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/collection_dashboard/domain/entities/home_screen_entity.dart";
import "package:fos_collection/features/collection_dashboard/domain/repository/dashboard_repository.dart";
import "package:fos_collection/features/collection_dashboard/presentation/bloc/home/home_screen_bloc.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/account/utils/allocated_accounts_utils.dart";
import "package:fos_collection/features/common/collection_summary/domain/repo/collection_summary_repo.dart";
import "package:fos_collection/features/common/collection_summary/domain/sync_status.dart";
import "package:fos_collection/features/common/services/domain/entity/remote_config_entity.dart";
import "package:fos_collection/features/common/services/domain/repository/remote_config_repository.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:fos_collection/features/common/user/domain/repository/user_info_repository.dart";
import "package:fos_collection/features/notifications/domain/repositories/notifications_repository.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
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

class MockDashboardRepository extends Mock implements DashboardRepository {}

class MockCollectionSummaryRepo extends Mock implements CollectionSummaryRepo {}

class MockRemoteConfigRepository extends Mock
    implements RemoteConfigRepository {}

late MockAllocatedAccountsRepository mockAllocatedAccountsRepository;
late MockUserInfoRepository mockUserInfoRepository;
late HomeScreenBloc homeScreenBloc;
late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
late MockNotificationRepository mockNotificationRepository;
late MockDashboardRepository mockDashboardRepository;
late URLLauncherHelper urlLauncherHelper;
late MockCollectionSummaryRepo mockCollectionSummaryRepo;
late MockRemoteConfigRepository mockRemoteConfigRepository;

void init() {
  mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
  mockUserInfoRepository = MockUserInfoRepository();
  mockAllocatedAccountsRepository = MockAllocatedAccountsRepository();
  mockNotificationRepository = MockNotificationRepository();
  mockDashboardRepository = MockDashboardRepository();
  mockCollectionSummaryRepo = MockCollectionSummaryRepo();
  urlLauncherHelper = URLLauncherHelper();
  mockRemoteConfigRepository = MockRemoteConfigRepository();
  homeScreenBloc = HomeScreenBloc(
      networkConnectivityInfo: mockNetworkConnectivityInfo,
      accountListingRepo: mockAllocatedAccountsRepository,
      userInfoRepository: mockUserInfoRepository,
      notificationsRepo: mockNotificationRepository,
      dashboardRepository: mockDashboardRepository,
      urlLauncherHelper: urlLauncherHelper,
      collectionSummaryRepo: mockCollectionSummaryRepo,
      remoteConfigRepository: mockRemoteConfigRepository);
}

void main() {
  void launchUri({required bool canLaunch}) {
    MethodChannel("plugins.flutter.io/url_launcher")
        .setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == "canLaunch") {
        return Future.value(canLaunch); // set initial values here if desired
      }
      if (methodCall.method == "launch") {
        return Future.value(canLaunch); // set initial values here if desired
      }
      return null;
    });
  }

  setUp(() {
    init();
  });
  tearDown(() {
    homeScreenBloc.close();
  });

  String empId = "24004088";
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
    caseType: CaseType.pd,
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
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockNotificationRepository.getUnReadNotificationCount())
          .thenAnswer((_) => Future.value(2));

      homeScreenBloc.add(HomeSearchIconTapEvent());
      final expectedStates = [
        HomeScreenCompletedState(status: HomeScreenStatus.initial),
      ];
      expectLater(homeScreenBloc.stream, emitsInOrder(expectedStates));
    });

    //TODO:- Need to Fix it Firebase issue
    /*test(
        "emits AllocatedAccountsLoadedState when GetLandingCollectionsEvent is added",
        () async {
      // Arrange
      when(() => mockRemoteConfigRepository.getRemoteConfigData()).thenAnswer(
          (_) => Future.value(RemoteConfigEntity(enableDaemonApp: false)));
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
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
            userRole: userInfoEntity.userRole,
            userType: userInfoEntity.userType)),
      );
      when(() => mockDashboardRepository.fetchDashboardDetails(
          userType: UserType.blm,
          empId: empId,
          userAccessType: UserAccessType.fieldExecutive,
          isSuperVisor: false)).thenAnswer(
        (_) => Future.value(Success(HomeScreenEntity(
          myCollectionSummary: [],
          myTasksList: [],
          performanceMetricList: [],
          xoxodayIncentive: "",
          xoxodayUrl: "",
          syncStatus: SyncStatus.Success,
        ))),
      );
      // Act
      homeScreenBloc.add(GetLandingCollectionsEvent());

      await untilCalled(() => mockUserInfoRepository.getUserInfo());
      await untilCalled(() => mockDashboardRepository.fetchDashboardDetails(
          userType: UserType.blm,
          empId: empId,
          userAccessType: UserAccessType.fieldExecutive,
          isSuperVisor: false));
      // Assert
      verify(() => mockUserInfoRepository.getUserInfo());
      verify(() => mockDashboardRepository.fetchDashboardDetails(
          userType: UserType.blm,
          empId: empId,
          userAccessType: UserAccessType.fieldExecutive,
          isSuperVisor: false));
    });*/
  });

  //TODO:- Need to Fix it Firebase issue
  /*test("emits FetchUserData when GetLandingCollectionsEvent is added",
      () async {
    // Arrange
    when(() => mockRemoteConfigRepository.getRemoteConfigData()).thenAnswer(
        (_) => Future.value(RemoteConfigEntity(enableDaemonApp: false)));
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockNotificationRepository.getUnReadNotificationCount())
        .thenAnswer((_) => Future.value(2));

    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer(
      (_) => Future.value(UserInfoEntity(
          name: userInfoEntity.name,
          branchCode: "",
          designationCode: userInfoEntity.designationCode,
          emailId: userInfoEntity.emailId,
          mobileNo: userInfoEntity.mobileNo,
          empCode: userInfoEntity.empCode,
          userRole: userInfoEntity.userRole,
          userType: userInfoEntity.userType)),
    );
    when(() => mockDashboardRepository.fetchDashboardDetails(
        userType: UserType.blm,
        empId: empId,
        userAccessType: UserAccessType.fieldExecutive,
        isSuperVisor: false)).thenAnswer(
      (_) => Future.value(Success(HomeScreenEntity(
        myCollectionSummary: [],
        myTasksList: [],
        performanceMetricList: [],
        xoxodayIncentive: "",
        xoxodayUrl: "",
        syncStatus: SyncStatus.Success,
      ))),
    );

    when(() => mockUserInfoRepository.fetchUserInfoData()).thenAnswer(
      (_) => Future.value(Success(UserInfoEntity(
          name: userInfoEntity.name,
          branchCode: userInfoEntity.branchCode,
          designationCode: userInfoEntity.designationCode,
          emailId: userInfoEntity.emailId,
          mobileNo: userInfoEntity.mobileNo,
          empCode: userInfoEntity.empCode,
          userRole: userInfoEntity.userRole,
          userType: userInfoEntity.userType))),
    );

    // Act
    homeScreenBloc.add(GetLandingCollectionsEvent());
    await untilCalled(() => mockUserInfoRepository.getUserInfo());
    await untilCalled(() => mockUserInfoRepository.fetchUserInfoData());
    await untilCalled(() => mockDashboardRepository.fetchDashboardDetails(
        userType: UserType.blm,
        empId: empId,
        userAccessType: UserAccessType.fieldExecutive,
        isSuperVisor: false));
    // Assert
    verify(() => mockUserInfoRepository.getUserInfo());
    verify(() => mockUserInfoRepository.fetchUserInfoData());
    verify(() => mockDashboardRepository.fetchDashboardDetails(
        userType: UserType.blm,
        empId: empId,
        userAccessType: UserAccessType.fieldExecutive,
        isSuperVisor: false));
  });

  test("Emit Error States User Data", () async {
    when(() => mockRemoteConfigRepository.getRemoteConfigData()).thenAnswer(
        (_) => Future.value(RemoteConfigEntity(enableDaemonApp: false)));
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));

    when(() => mockNotificationRepository.getUnReadNotificationCount())
        .thenAnswer((_) => Future.value(2));

    when(() => mockUserInfoRepository.getUserInfo()).thenAnswer(
      (_) => Future.value(UserInfoEntity(
          name: userInfoEntity.name,
          branchCode: "",
          designationCode: userInfoEntity.designationCode,
          emailId: userInfoEntity.emailId,
          mobileNo: userInfoEntity.mobileNo,
          empCode: userInfoEntity.empCode,
          userRole: userInfoEntity.userRole,
          userType: userInfoEntity.userType)),
    );
    when(() => mockDashboardRepository.fetchDashboardDetails(
        userType: UserType.blm,
        empId: empId,
        userAccessType: UserAccessType.fieldExecutive,
        isSuperVisor: false)).thenAnswer(
      (_) => Future.value(Success(HomeScreenEntity(
        myCollectionSummary: [],
        myTasksList: [],
        performanceMetricList: [],
        xoxodayIncentive: "",
        xoxodayUrl: "",
        syncStatus: SyncStatus.Success,
      ))),
    );

    when(() => mockUserInfoRepository.fetchUserInfoData())
        .thenAnswer((_) => Future.value(
              Fail(ErrorResponse("", [""])),
            ));
    // Act
    homeScreenBloc.add(GetLandingCollectionsEvent());
    await untilCalled(() => mockUserInfoRepository.getUserInfo());
    await untilCalled(() => mockUserInfoRepository.fetchUserInfoData());
    await untilCalled(() => mockDashboardRepository.fetchDashboardDetails(
        userType: UserType.blm,
        empId: empId,
        userAccessType: UserAccessType.fieldExecutive,
        isSuperVisor: false));
    // Assert
    verify(() => mockUserInfoRepository.getUserInfo());
    verify(() => mockUserInfoRepository.fetchUserInfoData());
    verify(() => mockDashboardRepository.fetchDashboardDetails(
        userType: UserType.blm,
        empId: empId,
        userAccessType: UserAccessType.fieldExecutive,
        isSuperVisor: false));
  });*/

  test("emits XOXOUrlLaunchTapState when XOXOUrlLaunchTapEvent is added",
      () async {
    launchUri(canLaunch: true);
    homeScreenBloc.add(XOXOUrlLaunchTapEvent(url: "https://www.google.com/"));
  });

  test(
      "emits XOXOUrlLaunchTapState when XOXOUrlLaunchTapEvent With Error State",
      () async {
    launchUri(canLaunch: false);
    homeScreenBloc.add(XOXOUrlLaunchTapEvent(url: "https://www.google.com/"));
  });
  test(
      "emits HomeScreenLoadedState when SearchScreenSearchIconTapEvent is added",
      () async {
    // Arrang
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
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
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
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
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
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
