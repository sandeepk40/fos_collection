import 'dart:convert';
import 'dart:io';
import 'package:network/repository/models/result.dart';
import 'package:path/path.dart' as path;
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/local/allocated_accounts_db_datasource.dart';
import 'package:fos_collection/features/allocated_accounts/data/datasource/remote/allocated_account_api.dart';
import 'package:fos_collection/features/allocated_accounts/data/model/allocated_account_resp_model.dart';
import 'package:mocktail/mocktail.dart';
import 'package:network/utils/connectivity_info.dart';

class MockAllocatedAccountApi extends Mock implements AllocatedAccountApi {}

class MockAllocatedAccountsDbDataSource extends Mock
    implements AllocatedAccountsDbDataSource {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

void main() {
  late MockAllocatedAccountApi mockAllocatedAccountApi;

  setUp(() => {
        mockAllocatedAccountApi = MockAllocatedAccountApi(),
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

    test("Allocated Account Success Response", () async {
      var filePath =
          path.join('test', 'resources', 'allocated_account_online.json');
      final file = File(filePath);
      final jsonString = await file.readAsString();
      final data = json.decode(jsonString);
      var expectedResponse = AllocatedAccountRespModel.fromJson(data);
      // Stub the `sound` method.
      when(() => mockAllocatedAccountApi.fetchAllocatedAccounts())
          .thenAnswer((_) async => expectedResponse);
      final result = await mockAllocatedAccountApi.fetchAllocatedAccounts();
      expect(result, expectedResponse);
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
