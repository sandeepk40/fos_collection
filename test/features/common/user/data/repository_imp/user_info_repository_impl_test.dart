import "package:database/user/user_account_database_connector.dart";
import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/user/data/datasource/remote/user_info_api.dart";
import "package:fos_collection/features/common/user/data/models/user_info_response_model.dart";
import "package:fos_collection/features/common/user/data/repository_impl/user_info_repository_impl.dart";
import "package:fos_collection/features/common/user/domain/entities/user_info_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage.dart";
import "package:storage/src/secure_storage.dart";

class MockUserInfoApi extends Mock implements UserInfoApi {
  MockUserInfoApi(MockDio mockDio);
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

class MockUserInfoDataDBSource extends Mock
    implements UserAccountDatabaseConnector {}

void main() {
  late MockUserInfoApi mockUserInfoApi;
  late UserInfoRepositoryImpl userInfoRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockDio mockDio;
  late Storage secureStorage;

  setUp(() => {
        secureStorage = SecureStorage(),
        mockDio = MockDio(),
        mockUserInfoApi = MockUserInfoApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        userInfoRepositoryImpl = UserInfoRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            userAccountDatabaseConnector: MockUserInfoDataDBSource(),
            userInfoApi: mockUserInfoApi)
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

  test("Network Status when connected", () async {
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    final result = await mockNetworkConnectivityInfo.isInternetAvailable();
    //assert
    expect(result, equals(true));
  });

  Future<bool> setUserInfo() async {
    String userInfo = '{"name": "Rahul Sharma"}';
    try {
      await secureStorage.setItem(key: "user_info", value: userInfo);
      return true;
    } on Exception catch (_) {
      return false;
    }
  }

  test("set user info locally test", () async {
    // Stub the `sound` method.
    final result = await setUserInfo();
    //assert
    expect(result, equals(true));
  });

  test("Network Status when not connected", () async {
    // Stub the `sound` method.
    Result<UserInfoEntity> result =
        await userInfoRepositoryImpl.fetchUserInfoData();
    //Assert
    expect(result.status, Status.Success);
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
      reportingTo: "",
      verticalCode: "");
  UserInfoResponseData userInfoResponseData = UserInfoResponseData(
      reporteesList: [], rolesData: [], userData: userData, directReports: []);
  /*test("User Info Success Response", () async {
    var response =
        UserInfoResponseModel(status: "success", data: userInfoResponseData);
    // Stub the `sound` method.
    when(() => mockNetworkConnectivityInfo.isInternetAvailable())
        .thenAnswer((_) => Future.value(true));
    when(() => mockUserInfoApi.fetchLandingCollectionsData())
        .thenAnswer((_) => Future.value(response));

    Result<UserInfoEntity> result =
        await userInfoRepositoryImpl.fetchUserInfoData(); //Assert
    expect(result.status, Status.Success);
  });*/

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
