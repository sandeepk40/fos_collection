import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/core/extensions/enum_extensions.dart';
import 'package:fos_collection/features/allocated_accounts/data/repository_imp/allocated_accounts_repository_impl.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_request_entity.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_db.dart';
import 'package:network/networkmanager/dio_network_manager.dart';
import 'package:network/repository/models/result.dart';
import 'package:path/path.dart' as path;
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/local/allocated_accounts_db_datasource.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/remote/allocated_account_api.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_account_resp_model.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/utils/connectivity_info.dart';

class MockAllocatedAccountApi extends Mock implements AllocatedAccountApi {
  MockAllocatedAccountApi(MockDio mockDio);
}

class MockAllocatedAccountsDbDataSource extends Mock
    implements AllocatedAccountsDbDataSource {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockAllocatedAccountApi mockAllocatedAccountApi;
  late AllocatedAccountsRepositoryImpl allocatedAccountsRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late MockAllocatedAccountsDbDataSource mockAllocatedAccountsDbDataSource;
  late MockDio mockDio;

  setUp(() => {
        mockDio = MockDio(),
        mockAllocatedAccountApi = MockAllocatedAccountApi(mockDio),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockAllocatedAccountsDbDataSource = MockAllocatedAccountsDbDataSource(),
        allocatedAccountsRepositoryImpl = AllocatedAccountsRepositoryImpl(
            networkInfo: mockNetworkConnectivityInfo,
            accountListingDbDataSource: mockAllocatedAccountsDbDataSource,
            allocatedAccountApi: mockAllocatedAccountApi)
      });

  group('allocated Accounts', () {
    test("Allocated Account Success Status", () async {
      var filePath =
          path.join('test', 'resources', 'allocated_account_online.json');
      final file = File(filePath);
      final jsonString = await file.readAsString();
      final data = json.decode(jsonString);
      var expectedResponse = AllocatedAccountRespModel.fromJson(data);
      // Stub the `sound` method.
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts())
        ..thenAnswer((_) async => expectedResponse);
      final result = await mockAllocatedAccountApi.fetchAllocatedAccounts();
      expect(checkResponseStatus(result.status), APIStatus.success);
    });

    test("Network Status", () async {
      var filePath =
          path.join('test', 'resources', 'allocated_account_online.json');
      final file = File(filePath);
      final jsonString = await file.readAsString();
      final data = json.decode(jsonString);
      var expectedResponse = AllocatedAccountRespModel.fromJson(data);
      // Stub the `sound` method.
      // when(() => mockNetworkConnectivityInfo.isConnected())
      //     .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts())
          .thenAnswer((_) async => expectedResponse);
      //act
      // AllocatedAccountsReqEntity accountsReqEntity = AllocatedAccountsReqEntity(pageSize: 10,pageNumber: 1);
      await allocatedAccountsRepositoryImpl.fetchAllocatedAccounts(any());
      //assert
      // verify(mockNetworkConnectivityInfo.isConnected);
      expect(mockNetworkConnectivityInfo.isConnected, equals(true));
    });

    test("Allocated Account Success Response", () async {
      var filePath =
          path.join('test', 'resources', 'allocated_account_online.json');
      final file = File(filePath);
      final jsonString = await file.readAsString();
      final data = json.decode(jsonString);
      var expectedResponse = AllocatedAccountRespModel.fromJson(data);

      var resModel1 = AllocatedAccountModel(
          loanAccountNumber: '',
          firstName: '',
          middleName: '',
          fatherName: '',
          lastName: '',
          accountStatus: 'PD',
          overdueDemand: 0,
          currentDemand: 0,
          riskRating: '',
          openingDPD: '',
          currentDPD: '',
          isCCReferred: false,
          dueDate: '',
          badDebtDate: '',
          lastEMIDate: '',
          dlDate: '',
          disposalLossAmount: 0,
          disposalLossDate: '');
      var response = AllocatedAccountRespModel(
          status: 'success',
          data: AllocatedAccountDataResp(
              allocatedAccounts: [resModel1], totalCount: 100));

      var resEntity1 = AllocatedAccountEntity(
          accountName: '',
          ccReferred: false,
          loanAccountNumber: '',
          amount: '0',
          dDate: '',
          lastEmiDate: '',
          caseType: CaseType.PD,
          currentDPD: '',
          currentDemand: '0',
          openingDPD: '',
          riskRatingText: '',
          riskType: RiskType.none,
          riskRatingColor:
              allocatedAccountsRepositoryImpl.getRiskType('').riskTypeColor);

      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts())
          .thenAnswer((_) => Future.value(response));
      // AllocatedAccountsReqEntity accountsReqEntity =
      //     AllocatedAccountsReqEntity(null);
      Result<AllocatedAccountDataEntity> result =
          await allocatedAccountsRepositoryImpl.fetchAllocatedAccounts(null);
      //Assert
      expect(result.status, Status.Success);
      expect((result as Success<AllocatedAccountDataEntity>).data,
          AllocatedAccountDataEntity([resEntity1], response.data.totalCount));
    });

    /* test("Allocated Account Offline Success Response", () async {
      List<AllocatedAccountDB> listAllocatedAccounts = [];
      AllocatedAccountDB allocatedAccountDB = AllocatedAccountDB(
          accountName: 'Balram',
          loanAccountNumber: 'LOREM123456354',
          amount: '10000',
          dDate: '23 Sep 2023',
          caseType: CaseType.PD,
          ccReferred: true,
          openingDPD: '10',
          currentDPD: '20');
      listAllocatedAccounts.add(allocatedAccountEntity);
      // Stub the `sound` method.
      when(() => mockAllocatedAccountsDbDataSource.fetchAccountListing(1, 10))
          .thenAnswer((_) async => expectedResponse);
      final result =
      await allocatedAccountsRepositoryImpl.fetchAllocatedAccountListingOffline(10, 1);
      //Assert
      expect(result, equals(expectedResponse));
    });*/

    test("Allocated Account Offline Mapping Entity", () async {
      List<AllocatedAccountEntity> listAllocatedAccounts = [];
      AllocatedAccountEntity allocatedAccountEntity = AllocatedAccountEntity(
          accountName: 'Balram Naidu',
          loanAccountNumber: 'LOREM123456354',
          amount: '10000',
          riskType: RiskType.mediumRisk,
          dDate: '23 Sep 2023',
          caseType: CaseType.BD,
          ccReferred: true,
          openingDPD: '10',
          currentDPD: '20');
      listAllocatedAccounts.add(allocatedAccountEntity);

      List<AllocatedAccountDB> offlineListAllocatedAccounts = [];
      AllocatedAccountDB allocatedAccountDB = AllocatedAccountDB(
          'Balram',
          'Naidu',
          10000,
          'Medium Risk',
          'LOREM123456354',
          DateTime.now(),
          'BD');
      offlineListAllocatedAccounts.add(allocatedAccountDB);
      // Stub the `sound` method.
      when(() => allocatedAccountsRepositoryImpl.mapAccountListingOfflineEntity(
          offlineListAllocatedAccounts)).thenReturn(listAllocatedAccounts);

      //Assert
      verify(() => allocatedAccountsRepositoryImpl
          .mapAccountListingOfflineEntity(offlineListAllocatedAccounts));
    });

    test("Allocated Account Failure Status", () async {
      var expectedResponse = AllocatedAccountRespModel(
          status: 'failure',
          data: AllocatedAccountDataResp(allocatedAccounts: [], totalCount: 0));
      // Stub the `sound` method.
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts())
          .thenAnswer((_) async => expectedResponse);
      final result = await mockAllocatedAccountApi.fetchAllocatedAccounts();
      expect(checkResponseStatus(result.status), APIStatus.failure);
    });
  });
}
