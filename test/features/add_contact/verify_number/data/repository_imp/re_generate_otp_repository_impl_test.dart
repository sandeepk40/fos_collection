import "package:fos_collection/features/add_contact/verify_number/data/datasource/remote/re_generate_otp_api.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/re_generate_otp_request_model.dart";
import "package:fos_collection/features/add_contact/verify_number/data/model/re_generate_otp_response_model.dart"
    as result_Data;
import "package:fos_collection/features/add_contact/verify_number/data/model/re_generate_otp_response_model.dart";
import "package:fos_collection/features/add_contact/verify_number/data/repository_imp/re_generate_otp_repository_impl.dart";
import "package:fos_collection/features/add_contact/verify_number/domain/entities/re_generate_otp_entity.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart" as result_global;
import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockReGenerateOtpApi extends Mock implements ReGenerateOtpApi {}

void main() {
  late ReGenerateOtpRepositoryImpl repository;
  late MockNetworkConnectivityInfo mockNetworkInfo;
  late MockReGenerateOtpApi mockReGenerateOtpApi;

  setUp(() {
    mockNetworkInfo = MockNetworkConnectivityInfo();
    mockReGenerateOtpApi = MockReGenerateOtpApi();
    repository = ReGenerateOtpRepositoryImpl(
        networkInfo: mockNetworkInfo, reGenerateOtpApi: mockReGenerateOtpApi);
  });

  group("requestReGenerateOtp", () {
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

      final requestModel = ReGenerateOtpRequestModel(
          ipaddress: "192.168.1.1", email: "", mobile: "1234567890");

      final mockResponseModel = ReGenerateOtpResponseModel(
        status: "success",
        data: Data(
            success: "false",
            message: "OTP generated successfully",
            statusCode: "s101",
            result: result_Data.Result(statusMessage: "success1")),
      );
      when(() => mockNetworkInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockReGenerateOtpApi.requestReGenerateOtpCall(
              reGenerateOtpRequestModel: requestModel))
          .thenAnswer((_) => Future.value(mockResponseModel));

      // Act
      result_global.Result<ReGenerateOtpEntity> result =
          await repository.requestReGenerateOtp(
        customerNumber: "1234567890",
        ipAddress: "192.168.1.1",
      );

      // Assert
      expect(result.status, result_global.Status.Success);
    });
    test("when API call fails", () async {
      // Arrange
      final mockFailureResponse = ReGenerateOtpResponseModel(
        status: "failure",
        errorResponse: ErrorResponse("500", ["Internal Server Error"]),
      );
      when(() => mockNetworkInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      final requestModel = ReGenerateOtpRequestModel(
          ipaddress: "192.168.1.1", mobile: "1234567890");

      when(() => mockReGenerateOtpApi.requestReGenerateOtpCall(
              reGenerateOtpRequestModel: requestModel))
          .thenAnswer((_) => Future.value(mockFailureResponse));

      // Act
      result_global.Result<ReGenerateOtpEntity> result =
          await repository.requestReGenerateOtp(
        customerNumber: "1234567890",
        ipAddress: "192.168.1.1",
      );

      // Assert
      expect(result.status, Status.Failure);
    });
  });
}
