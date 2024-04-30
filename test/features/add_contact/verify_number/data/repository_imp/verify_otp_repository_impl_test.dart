import "package:fos_collection/features/add_contact/verify_number/data/datasource/remote/verify_otp_api.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/verify_otp_request_model.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/verify_otp_response_model.dart";
import "package:fos_collection/features/add_contact/verify_number/data/repository_imp/verify_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/verify_number/domain/entities/verify_otp_entity.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart" as result_common;
import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockVerifyOtpApi extends Mock implements VerifyOtpApi {}

void main() {
  late VerifyOtpRepositoryImpl repository;
  late MockNetworkConnectivityInfo mockNetworkInfo;
  late MockVerifyOtpApi mockVerifyOtpApi;

  setUp(() {
    mockNetworkInfo = MockNetworkConnectivityInfo();
    mockVerifyOtpApi = MockVerifyOtpApi();
    repository = VerifyOtpRepositoryImpl(
        networkInfo: mockNetworkInfo, verifyOtpApi: mockVerifyOtpApi);
  });

  group("VerifyOtp", () {
    test("Network Status when connected", () async {
      when(() => mockNetworkInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final result = await mockNetworkInfo.isConnected();
      //assert
      expect(result, equals(true));
    });

    test("Network Status when not connected", () async {
      when(() => mockNetworkInfo.isConnected())
          .thenAnswer((_) => Future.value(false));
      final result = await mockNetworkInfo.isConnected();
      //Assert
      expect(result, equals(false));
    });

    test("when network is connected and API call is successful", () async {
      // Arrange
      when(() => mockNetworkInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final requestModel = VerifyOtpRequestModel(
          ipaddress: "192.168.1.1", otp: "123678", mobile: "1234567890");

      final mockResponseModel = VerifyOtpResponseModel(
        status: "success",
        data: Data(
            success: "false",
            message: "OTP generated successfully",
            statusCode: "s101",
            result: Result(statusMessage: "success")),
      );
      when(() => mockVerifyOtpApi.requestVerifyOtpCall(
              verifyOtpRequestModel: requestModel))
          .thenAnswer((_) => Future.value(mockResponseModel));

      // Act
      result_common.Result<VerifyOtpEntity> result =
          await repository.requestVerifyOtp(
              customerNumber: "1234567890",
              ipAddress: "192.168.1.1",
              otp: "123678");

      // Assert
      expect(result.status, result_common.Status.Success);
    });
    test("when API call fails", () async {
      // Arrange
      final mockFailureResponse = VerifyOtpResponseModel(
        status: "failure",
        errorResponse: ErrorResponse("500", ["Internal Server Error"]),
      );
      when(() => mockNetworkInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final requestModel = VerifyOtpRequestModel(
          ipaddress: "192.168.1.1", otp: "123678", mobile: "1234567890");

      when(() => mockVerifyOtpApi.requestVerifyOtpCall(
              verifyOtpRequestModel: requestModel))
          .thenAnswer((_) => Future.value(mockFailureResponse));

      // Act
      result_common.Result<VerifyOtpEntity> result =
          await repository.requestVerifyOtp(
              customerNumber: "1234567890",
              ipAddress: "192.168.1.1",
              otp: "123678");
      // Assert
      expect(result.status, result_common.Status.Failure);
    });
  });
}
