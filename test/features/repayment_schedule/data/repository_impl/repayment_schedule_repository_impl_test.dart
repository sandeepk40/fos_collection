import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/repayment_schedule/data/datasource/remote/repayment_schedule_api.dart";
import "package:fos_collection/features/accounts/repayment_schedule/data/model/repayment_schedule_request_model.dart";
import "package:fos_collection/features/accounts/repayment_schedule/data/model/repayment_schedule_response_model.dart";
import "package:fos_collection/features/accounts/repayment_schedule/data/repository_impl/repayment_schedule_repository_impl.dart";
import "package:fos_collection/features/accounts/repayment_schedule/domain/entities/repayment_schedule_list_entity.dart";
import "package:fos_collection/features/accounts/repayment_schedule/domain/repositories/repayment_schedule_repository.dart";

import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../mock_data/mock_repayment_schedule_remote_data_source.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockRepaymentScheduleApi extends Mock implements RepaymentScheduleApi {}

class MockDio extends Mock implements Dio {}

void main() {
  late MockRepaymentScheduleApi mockRepaymentScheduleApi;
  late RepaymentScheduleRepository repaymentScheduleRepositoryImpl;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;

  setUp(() => {
        mockRepaymentScheduleApi = MockRepaymentScheduleApi(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        repaymentScheduleRepositoryImpl = RepaymentScheduleRepositoryImpl(
          repaymentScheduleApi: mockRepaymentScheduleApi,
          networkInfo: mockNetworkConnectivityInfo,
        ),
      });

  group("Repayment Schedule Details", () {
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

    test("Repayment Schedule Success Response", () async {
      var response = RepaymentScheduleResponseModel.fromJson(
          repaymentScheduleSuccessResponse);
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRepaymentScheduleApi.fetchRepaymentSchedule(
          hpaNumber: "1234")).thenAnswer((_) => Future.value(response));

      Result<RepaymentScheduleListEntity> result =
          await repaymentScheduleRepositoryImpl.fetchRepaymentSchedule(
              repaymentScheduleRequestModel:
                  RepaymentScheduleRequestModel(hpaNumber: "1234")); //Assert
      expect(result.status, Status.Success);
    });

    test("Allocated Account Failure Status", () async {
      var expectedResponse = RepaymentScheduleResponseModel(
        status: "failure",
        repaymentSchedule: [],
      );
      // Stub the `sound` method.
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRepaymentScheduleApi.fetchRepaymentSchedule())
          .thenAnswer((_) => Future.value(expectedResponse));
      final result =
          await repaymentScheduleRepositoryImpl.fetchRepaymentSchedule();
      expect(result.status, Status.Failure);
    });
  });
}
