import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart" as result_common;
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/add_contact/add_number/data/datasource/remote/generate_otp_api.dart";
import "package:fos_collection/features/add_contact/add_number/data/model/generate_otp_request_model.dart";
import "package:fos_collection/features/add_contact/add_number/data/model/generate_otp_response_model.dart";
import "package:fos_collection/features/add_contact/add_number/data/repository_imp/generate_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/add_number/domain/entities/generate_otp_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockGenerateOtpApi extends Mock implements GenerateOtpApi {}

void main() {
  late GenerateOtpRepositoryImpl repository;
  late MockNetworkConnectivityInfo mockNetworkInfo;
  late MockGenerateOtpApi mockGenerateOtpApi;

  setUp(() {
    mockNetworkInfo = MockNetworkConnectivityInfo();
    mockGenerateOtpApi = MockGenerateOtpApi();
    repository = GenerateOtpRepositoryImpl(
        networkInfo: mockNetworkInfo, generateOtpApi: mockGenerateOtpApi);
  });

  group("requestGenerateOtp", () {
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
      final requestModel = GenerateOtpRequestModel(
          ipaddress: "192.168.1.1", email: "", mobile: "1234567890");

      final mockResponseModel = GenerateOtpResponseModel(
        status: "success",
        data: Data(
            success: "false",
            message: "OTP generated successfully",
            statusCode: "s101",
            result: Result(statusMessage: "success")),
      );
      when(() => mockGenerateOtpApi.requestGenerateOtpCall(
              generateOtpRequestModel: requestModel))
          .thenAnswer((_) => Future.value(mockResponseModel));

      // Act
      result_common.Result<GenerateOtpEntity> result =
          await repository.requestGenerateOtp(
        customerNumber: "1234567890",
        ipAddress: "192.168.1.1",
      );

      // Assert
      expect(result.status, result_common.Status.Success);
    });
    test("when API call fails", () async {
      // Arrange
      final mockFailureResponse = GenerateOtpResponseModel(
        status: "failure",
        errorResponse: ErrorResponse("500", ["Internal Server Error"]),
      );
      when(() => mockNetworkInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final requestModel = GenerateOtpRequestModel(
          ipaddress: "192.168.1.1", mobile: "1234567890");

      when(() => mockGenerateOtpApi.requestGenerateOtpCall(
              generateOtpRequestModel: requestModel))
          .thenAnswer((_) => Future.value(mockFailureResponse));

      // Act
      result_common.Result<GenerateOtpEntity> result =
          await repository.requestGenerateOtp(
        customerNumber: "1234567890",
        ipAddress: "192.168.1.1",
      );

      // Assert
      expect(result.status, result_common.Status.Failure);
    });
  });
}
