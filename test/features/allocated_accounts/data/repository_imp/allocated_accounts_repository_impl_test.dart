import 'dart:async';
import 'package:dio/dio.dart';
import 'package:fos_collection/core/collection_enums.dart';
import 'package:fos_collection/core/extensions/enum_extensions.dart';
import 'package:fos_collection/core/utils/common_utils.dart';
import 'package:fos_collection/features/allocated_accounts/allocated_accounts_constants.dart';
import 'package:fos_collection/features/allocated_accounts/data/repository_imp/allocated_accounts_repository_impl.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_entity.dart';
import 'package:fos_collection/features/allocated_accounts/domain/entities/allocated_account_request_entity.dart';
import 'package:fos_collection/features/allocated_accountsync/data/models/allocated_account_db.dart';
import 'package:network/repository/models/result.dart';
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
    List<AllocatedAccountEntity> listAllocatedAccounts = [];
    AllocatedAccountEntity allocatedAccountEntity = AllocatedAccountEntity(
      accountName: 'Balram',
      loanAccountNumber: 'LOREM123456354',
      amount: '10000',
      dDate: '23 Sep 2023',
      caseType: CaseType.PD,
      ccReferred: true,
      openingDPD: '10',
      currentDPD: '20',
      riskRatingColor:
          CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
              .riskTypeColor,
      riskRatingText:
          CommonUtils.getRiskType(AllocatedAccountsConstants.kVeryLowRisk)
              .riskTypeText,
    );
    listAllocatedAccounts.add(allocatedAccountEntity);

    test("Network Status when connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkConnectivityInfo.isConnected();
      //assert
      expect(result, equals(true));
    });

    test("Network Status when not connected", () async {
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      final result = await mockNetworkConnectivityInfo.isConnected();
      //Assert
      expect(result, equals(false));
    });

    test("Allocated Account Success Response", () async {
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
          riskRatingColor: CommonUtils.getRiskType('').riskTypeColor);

      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts())
          .thenAnswer((_) => Future.value(response));

      Result<AllocatedAccountDataEntity> result =
          await allocatedAccountsRepositoryImpl.fetchAllocatedAccounts(null);
      //Assert
      expect(result.status, Status.Success);
      //expect((result as Success<AllocatedAccountDataEntity>).data,
      //AllocatedAccountDataEntity([resEntity1], response.data.totalCount));
    });

    test("Allocated Account Failure Status", () async {
      var expectedResponse = AllocatedAccountRespModel(
          status: 'failure',
          data: AllocatedAccountDataResp(allocatedAccounts: [], totalCount: 0));
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts())
          .thenAnswer((_) => Future.value(expectedResponse));
      final result =
          await allocatedAccountsRepositoryImpl.fetchAllocatedAccounts(null);
      expect(result.status, Status.Failure);
    });

    test("Allocated Account Offline Success Response", () async {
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

      List<AllocatedAccountEntity> listAllocatedAccountEntity = [];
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
          riskRatingColor: CommonUtils.getRiskType('').riskTypeColor);
      listAllocatedAccountEntity.add(resEntity1);
      AllocatedAccountDataEntity allocatedAccountDataEntity =
          AllocatedAccountDataEntity(
              listAllocatedAccountEntity, listAllocatedAccountEntity.length);

      List<AllocatedAccountDB> list = [];
      AllocatedAccountDB allocatedAccountDB =
          AllocatedAccountDB('', '', 0, '', '', DateTime.now(), 'PD');
      list.add(allocatedAccountDB);
      AllocatedAccountsReqEntity allocatedAccountsReqEntity =
          AllocatedAccountsReqEntity();
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      when(() => mockAllocatedAccountsDbDataSource.fetchAccountListing(0, 10))
          .thenReturn(list);
      //Assert
      Result<AllocatedAccountDataEntity> result =
          await allocatedAccountsRepositoryImpl
              .fetchAllocatedAccounts(allocatedAccountsReqEntity);
      //Assert
      expect(result.status, Status.Success);
    });
  });
}
