import "package:database/user/user_account_database_connector.dart";
import "package:database/user/user_profile_db.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/user/data/datasource/remote/user_info_api.dart";
import "package:fos_collection/features/common/user/data/models/user_info_response_model.dart";
import "package:fos_collection/features/common/user/data/repository_impl/user_info_repository_impl.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/assets/constants.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage.dart";

class MockUserInfoApi extends Mock implements UserInfoApi {
  MockUserInfoApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockUserInfoDataDBSource extends Mock
    implements UserAccountDatabaseConnector {}

class MockStorage extends Mock implements Storage {}

void main() {
  late MockUserInfoApi mockUserInfoApi;
  late UserInfoRepositoryImpl userInfoRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;
  late MockStorage mockStorage;
  late MockUserInfoDataDBSource mockUserInfoDataDBSource;

  setUp(() => {
        mockDio = MockDio(),
        mockUserInfoApi = MockUserInfoApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockUserInfoDataDBSource = MockUserInfoDataDBSource(),
        mockStorage = MockStorage(),
        userInfoRepositoryImpl = UserInfoRepositoryImpl(
          networkInfo: mockNetworkConnectivityInfo,
          userAccountDatabaseConnector: mockUserInfoDataDBSource,
          userInfoApi: mockUserInfoApi,
          storage: mockStorage,
        )
      });

  List<UserInfoEntity> listUserInfoEntity = [];
  UserInfoEntity userInfoEntity = UserInfoEntity(
      name: "Swapnil",
      branchCode: "HO",
      designationCode: "L4DH",
      empCode: "24004088",
      emailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
      verticalCode: "BLM",
      mobileNo: "9678006780");
  listUserInfoEntity.add(userInfoEntity);

  test("Network Status when connected", () async {
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    final result = await mockNetworkConnectivityInfo.isInternetAvailable();
    //assert
    expect(result, equals(true));
  });

  test("Network Status when not connected", () async {
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(false));
    final result = await mockNetworkConnectivityInfo.isInternetAvailable();
    //Assert
    expect(result, equals(false));
  });
  UserData userData = UserData(
      empCode: "24004088",
      name: "Swapnil",
      designationCode: "L4DH",
      branchCode: "HO",
      mailId: "AGARWALLA.ROHIT@MAHINDRA.COM",
      mobileNo: "9678006780",
      isConsentRequired: true,
      reportingTo: "",
      verticalCode: "blm",
      active: "A",
      endDate: "",
      operationCategory: "",
      isLmsActive: true,
      isFinoneActive: true);
  UserInfoResponseData userInfoResponseData = UserInfoResponseData(
      reporteesList: [], rolesData: [], userData: userData, directReports: []);

  test("User Info Success Response", () async {
    var response =
        UserInfoResponseModel(status: "success", data: userInfoResponseData);
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockUserInfoApi.fetchLandingCollectionsData())
        .thenAnswer((_) => Future.value(response));
    when(() => mockStorage.setItem(key: USER_VERTICAL_CODE, value: "blm"))
        .thenAnswer((_) => Future.value());
    when(() => mockUserInfoDataDBSource.updateUserProfileData(
        sub: "24004088",
        verticalCode: "blm",
        userRole: "businessAndCollections",
        isConsentRequired: true,
        mobileNo: "9678006780",
        designationCode: "L4DH",
        branchCode: "HO",
        reportingTo: "",
        userAccessType: "fieldExecutive",
        active: "A",
        endDate: "",
        operationCategory: "",
        reporteesList: [])).thenAnswer((_) => Future.value(true));

    Result<UserInfoEntity> result =
        await userInfoRepositoryImpl.fetchUserInfoData(); //Assert
    expect(result.status, Status.Success);
  });

  test("User Info Failure Response on DB issue", () async {
    var response =
        UserInfoResponseModel(status: "success", data: userInfoResponseData);
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockUserInfoApi.fetchLandingCollectionsData())
        .thenAnswer((_) => Future.value(response));
    when(() => mockStorage.setItem(key: USER_VERTICAL_CODE, value: "blm"))
        .thenThrow((_) => Exception());
    when(() => mockUserInfoDataDBSource.updateUserProfileData(
        sub: "24004088",
        verticalCode: "blm",
        userRole: "businessAndCollections",
        isConsentRequired: true,
        mobileNo: "9678006780",
        designationCode: "L4DH",
        branchCode: "HO",
        reportingTo: "",
        operationCategory: "",
        userAccessType: "fieldExecutive",
        reporteesList: [])).thenAnswer((_) => Future.value(false));

    Result<UserInfoEntity> result =
        await userInfoRepositoryImpl.fetchUserInfoData(); //Assert
    expect(result.status, Status.Failure);
  });

  test("User Info Failure Response on no network", () async {
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(false));
    Result<UserInfoEntity> result =
        await userInfoRepositoryImpl.fetchUserInfoData(); //Assert
    expect(result.status, Status.Failure);
  });

  test("User Info Success Response from DB", () async {
    var response =
        UserInfoResponseModel(status: "success", data: userInfoResponseData);
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockUserInfoApi.fetchLandingCollectionsData())
        .thenAnswer((_) => Future.value(response));
    when(() => mockStorage.setItem(key: USER_VERTICAL_CODE, value: "blm"))
        .thenAnswer((_) => Future.value());
    when(() => mockUserInfoDataDBSource.updateUserProfileData(
        sub: "24004088",
        verticalCode: "blm",
        userRole: "businessAndCollections",
        isConsentRequired: true,
        mobileNo: "9678006780",
        designationCode: "L4DH",
        branchCode: "HO",
        reportingTo: "",
        active: "A",
        endDate: "",
        operationCategory: "",
        userAccessType: "fieldExecutive",
        reporteesList: [])).thenAnswer((_) => Future.value(true));
    when(() => mockUserInfoDataDBSource.queryUserInfo())
        .thenAnswer((_) => UserProfileDB(
              "Swapnil",
              "AGARWALLA.ROHIT@MAHINDRA.COM",
              "24004088",
              userAccessType: "fieldExecutive",
              userRole: "businessAndCollections",
              verticalCode: "blm",
            ));

    Result<UserInfoEntity> result =
        await userInfoRepositoryImpl.fetchUserInfoData(); //Assert
    expect(result.status, Status.Success);
  });

  test("User Info Failure Response on mapping", () async {
    userInfoResponseData.reporteesList = [
      Reportee(sapCode: "12345", userName: "")
    ];
    var response =
        UserInfoResponseModel(status: "success", data: userInfoResponseData);
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockUserInfoApi.fetchLandingCollectionsData())
        .thenAnswer((_) => Future.value(response));
    when(() => mockStorage.setItem(key: USER_VERTICAL_CODE, value: "blm"))
        .thenAnswer((_) => Future.value());
    when(() => mockUserInfoDataDBSource.updateUserProfileData(
        sub: "24004088",
        verticalCode: "blm",
        userRole: "businessAndCollections",
        isConsentRequired: true,
        mobileNo: "9678006780",
        designationCode: "L4DH",
        branchCode: "HO",
        reportingTo: "",
        userAccessType: "fieldExecutive",
        reporteesList: [])).thenAnswer((_) => Future.value(true));

    Result<UserInfoEntity> result =
        await userInfoRepositoryImpl.fetchUserInfoData(); //Assert
    expect(result.status, Status.Failure);
  });

  test("User Info Failure Status", () async {
    var expectedResponse =
        UserInfoResponseModel(status: "failure", data: userInfoResponseData);
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockUserInfoApi.fetchLandingCollectionsData())
        .thenAnswer((_) => Future.value(expectedResponse));
    final result = await userInfoRepositoryImpl.fetchUserInfoData();
    expect(result.status, Status.Failure

        /// TODO- Skipped failure case until QA server is available.
        /// uncomment & replace with below once available
        //    Status.Failure
        );
  });
}
