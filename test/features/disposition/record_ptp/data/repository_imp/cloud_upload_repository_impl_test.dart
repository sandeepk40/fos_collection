import "package:dio/dio.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_config_collections_data_entity.dart";
import "package:fos_collection/features/data_sync/inbound/domain/entities/ptp_mom_master_data_offline_entity.dart";
import "package:fos_collection/features/disposition/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/disposition/record_ptp/data/model/media_upload_response_model.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/cloud_upload_repository_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:image_picker/image_picker.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";
import "package:retrofit/dio.dart";

class MockRecordPtpMomApi extends Mock implements RecordPtpApi {
  MockRecordPtpMomApi(MockDio mockDio);
}

class MockDio extends Mock implements Dio {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

void main() {
  late MockRecordPtpMomApi mockRecordPtpMomApi;
  late MockDio mockDio;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  late CloudUploadRepositoryImpl cloudUploadRepositoryImpl;

  setUp(() {
    mockDio = MockDio();
    mockRecordPtpMomApi = MockRecordPtpMomApi(mockDio);
    mockNetworkConnectivityInfo = MockNetworkConnectivityInfo();
    cloudUploadRepositoryImpl = CloudUploadRepositoryImpl(
        dispositionApi: mockRecordPtpMomApi,
        networkInfo: mockNetworkConnectivityInfo);
  });
  group("Upload Images to S3", () {
    Map<String, dynamic> uploadRequest = {
      "extension": "png",
      "name": "test_image.png",
      "size": "",
      "content":
          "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Ij4KICAgICAgICAgPGV4aWY6UGl4ZWxZRGltZW5zaW9uPjQxMDwvZXhpZjpQaXhlbFlEaW1lbnNpb24+CiAgICAgICAgIDxleGlmOlBpeGVsWERpbWVuc2lvbj42NjY8L2V4aWY6UGl4ZWxYRGltZW5zaW9uPgogICAgICAgICA8ZXhpZjpVc2VyQ29tbWVudD5TY3JlZW5zaG90PC9leGlmOlVzZXJDb21tZW50PgogICAgICA8L3JkZjpEZXNjcmlwdGlvbj4KICAgPC9yZGY6UkRGPgo8L3g6eG1wbWV0YT4KKIlrHAAAABxpRE9UAAAAAgAAAAAAAADNAAAAKAAAAM0AAADNAAARktusoxYAABFeSURBVHgB7N09kxzVFQbgJrcClNlGEVVKjCJrhfcPOHUApYIQQkWGWKFiQwQZDsEqOyDlD6xBEElOqFIkGzI5kHPbPXZP9Y5mhumeOdvn3vtstDvTffvc59zgrf7aV/7935/ODwECBAgQIECAAIETC7wiaJ5Y1HAECBAgQIAAAQIrAUHTQiBAgAABAgQIEAgREDRDWA1KgAABAgQIECAgaFoDBAgQIECAAAECIQKCZgirQQkQIECAAAECBARNa4AAAQIECBAgQCBEQNAMYTUoAQIECBAgQICAoGkNECBAgAABAgQIhAgImiGsBiVAgAABAgQIEBA0rQECBAgQIECAAIEQAUEzhNWgBAgQIECAAAECgqY1QIAAAQIECBAgECIgaIawGpQAAQIECBAgQEDQtAYIECBAgAABAgRCBATNEFaDEiBAgAABAgQICJrWAAECBAgQIECAQIiAoBnCalACBAgQIECAAAFB0xogQIAAAQIECBAIERA0Q1gNSoAAAQIECBAgIGhaAwQIECBAgAABAiECgmYIq0EJECBAgAABAgQETWuAAAECBAgQIEAgREDQDGE1KAECBAgQIECAgKBpDRAgQIAAAQIECIQICJohrAYlQIAAAQIECBAQNK0BAgQIECBAgACBEAFBM4TVoAQIECBAgAABAoKmNUCAAAECBAgQIBAiIGiGsBqUAAECBAgQIEBA0LQGCBAgQIAAAQIEQgQEzRBWgxIgQIAAAQIECAia1gABAgQIECBAgECIgKAZwmpQAgQIECBAgAABQdMaIECAAAECBAgQCBEQNENYDUqAAAECBAgQICBoWgMECBAgQIAAAQIhAoJmCKtBCRAgQIAAAQIEBE1rgAABAgQIECBAIERA0AxhNSgBAgQIECBAgICgaQ0QIECAAAECBAiECAiaIawGJUCAAAECBAgQEDStAQIECBAgQIAAgRABQTOE1aAECBAgQIAAAQKCpjVAgAABAgQIECAQIiBohrAalAABAgQIECBAQNC0BggQIECAAAECBEIEBM0QVoMSIECAAAECBAgImtYAAQIECBAgQIBAiICgGcJqUAIECBAgQIAAAUHTGiBAgAABAgQIEAgREDRDWA1KgAABAgQIECAgaFoDBAgQIECAAAECIQKCZgirQQkQIECAAAECBARNa4AAAQIECBAgQCBEQNAMYTUoAQIECBAgQICAoGkNECBAgAABAgQIhAgImiGsBiVAgAABAgQIEBA0rQECBAgQIECAAIEQAUEzhNWgBAgQIECAAAECgqY1QIAAAQIECBAgECIgaIawGpQAAQIECBAgQEDQtAYIECBAgAABAgRCBATNEFaDEiBAgAABAgQICJrWAAECBAgQIECAQIiAoBnCalACBAgQIECAAAFB0xogQIAAAQIECBAIERA0Q1gNSoAAAQIECBAgIGhaAwQIECBAgAABAiECgmYIq0EJECBAgAABAgQETWuAAAECBAgQIEAgREDQDGE1KAECBAgQIECAgKBpDRAgQIAAAQIECIQICJohrAYlQIAAAQIECBAQNK0BAgQIECBAgACBEAFBM4TVoAQIECBAgAABAoKmNUCAAAECBAgQIBAiIGiGsBqUAAECBAgQIEBA0LQGCBAgQIAAAQIEQgQEzRBWgxIgQIAAAQIECAia1gABAgQIECBAgECIgKAZwmpQAgQIECBAgAABQdMaIECAAAECBAgQCBEQNENYDUqAAAECBAgQICBoWgMECBAgQIAAAQIhAoJmCKtBCRAgQIAAAQIEBE1rgAABAgQIECBAIERA0AxhNSgBAgQIECBAgICgaQ0QIECAAAECBAiECAiaIawGJUCAAAECBAgQEDStAQIECBAgQIAAgRABQTOE1aAECBAgQIAAAQKCpjVAgAABAgQIECAQIiBohrAalAABAgQIECBAQNC0BggQIECAAAECBEIEBM0QVoMSIECAAAECBAgImtYAAQIECBAgQIBAiICgGcJqUAIECBAgQIAAAUHTGiBAgAABAgQIEAgREDRDWA1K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",
    };

    MediaUploadResponseModel responseModel = MediaUploadResponseModel(
        status: "success",
        mediaUploadResponseData: MediaUploadResponseData(
            size: "",
            extension: "jpeg",
            content: "",
            s3Key: "imageproof_1705642767075.jpeg",
            name: "imageproof"));

    test("Upload Images to S3 server => CollectPaymentVisit", () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCollectPayment, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kDoorLocked, "", "", 0, false, false, false);
      recordPtpEntity.selectedVehicleSeenOption = kYes;
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server => WillNotPayVisit", () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kWillNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kDoorLocked, "", "", 0, false, false, false);
      recordPtpEntity.selectedVehicleSeenOption = kYes;
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => WillNotPayVisit With InsuranceClaimPending",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kWillNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kInsuranceClaimPending, "", "", 0, false, false, false);
      recordPtpEntity.selectedInsuranceClaimFormOption = kYes;
      recordPtpEntity.selectedInsuranceClaimFormImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => WillNotPayVisit With WillNotPayVehicleTheftStolen",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kWillNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kWillNotPayVehicleTheftStolen, "", "", 0, false, false, false);
      recordPtpEntity.selectedHaveSeenFIROption = kYes;
      recordPtpEntity.selectedFIRImages = [
        XFile("test/resources/test_image.png")
      ];

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server => WillNotPayVisit With VehicleAccident",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kWillNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kVehicleAccident, "", "", 0, false, false, false);
      recordPtpEntity.selectedVehicleSeenOption = kYes;
      recordPtpEntity.selectedVehicleInsuranceImages = [
        XFile("test/resources/test_image.png")
      ];

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server => CanNotPayCall With CustomerExpired",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCanNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kCustomerExpired, "", "", 0, false, false, false);
      recordPtpEntity.selectedVehicleSeenOption = kYes;
      recordPtpEntity.selectedDeathCertificateImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => CanNotPayVisit With InsuranceClaimPending",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCanNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kInsuranceClaimPending, "", "", 0, false, false, false);
      recordPtpEntity.selectedInsuranceClaimFormOption = kYes;
      recordPtpEntity.selectedInsuranceClaimFormImages = [
        XFile("test/resources/test_image.png")
      ];

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => WillNotPayVisit With CanNotPayVehicleTheftStolen",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kWillNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kCanNotPayVehicleTheftStolen, "", "", 0, false, false, false);
      recordPtpEntity.selectedHaveSeenFIROption = kYes;
      recordPtpEntity.selectedFIRImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => WillNotPayVisit With CustomerCriticalIll",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kWillNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kCustomerCriticallyIll, "", "", 0, false, false, false);
      recordPtpEntity.selectedHaveSeenFIROption = kYes;
      recordPtpEntity.selectedMedicalReportsImages = [
        XFile("test/resources/test_image.png")
      ];
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server => WillNotPayVisit With Customer In Jail",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kWillNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kCustomerInJail, "", "", 0, false, false, false);
      recordPtpEntity.selectedHaveSeenFIROption = kYes;
      recordPtpEntity.selectedFIRImages = [
        XFile("test/resources/test_image.png")
      ];
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => WillNotPayVisit With CustomerCriticalIll",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kWillNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kCustomerHasSubleasedTheVehicle, "", "", 0, false, false, false);
      recordPtpEntity.selectedHaveSeenFIROption = kYes;
      recordPtpEntity.selectedNotaryAgreementImages = [
        XFile("test/resources/test_image.png")
      ];
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => WillNotPayVisit With VehicleSeizedByGovt",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kWillNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kVehicleSeizedByGovt, "", "", 0, false, false, false);
      recordPtpEntity.selectedHaveSeenFIROption = kYes;
      recordPtpEntity.selectedGovtLetterImages = [
        XFile("test/resources/test_image.png")
      ];
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => CanNotPayVisit With CustomerCriticalIll",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCanNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kCustomerCriticallyIll, "", "", 0, false, false, false);
      recordPtpEntity.selectedHaveSeenFIROption = kYes;
      recordPtpEntity.selectedMedicalReportsImages = [
        XFile("test/resources/test_image.png")
      ];
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server => CanNotPayVisit With Customer In Jail",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCanNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kCustomerInJail, "", "", 0, false, false, false);
      recordPtpEntity.selectedHaveSeenFIROption = kYes;
      recordPtpEntity.selectedFIRImages = [
        XFile("test/resources/test_image.png")
      ];
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => CanNotPayVisit With CustomerCriticalIll",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCanNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kCustomerHasSubleasedTheVehicle, "", "", 0, false, false, false);
      recordPtpEntity.selectedHaveSeenFIROption = kYes;
      recordPtpEntity.selectedNotaryAgreementImages = [
        XFile("test/resources/test_image.png")
      ];
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => CanNotPayVisit With VehicleSeizedByGovt",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCanNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kVehicleSeizedByGovt, "", "", 0, false, false, false);
      recordPtpEntity.selectedHaveSeenFIROption = kYes;
      recordPtpEntity.selectedGovtLetterImages = [
        XFile("test/resources/test_image.png")
      ];
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server => CanNotPayCall With CustomerExpired",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kCall;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCanNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kCustomerExpired, "", "", 0, false, false, false);
      recordPtpEntity.selectedHaveSeenFIROption = kYes;
      recordPtpEntity.selectedMedicalReportsImages = [
        XFile("test/resources/test_image.png")
      ];
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server => WillNotPayVisit With CustomerExpired",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kWillNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kCustomerExpired, "", "", 0, false, false, false);
      recordPtpEntity.selectedVehicleSeenOption = kYes;
      recordPtpEntity.selectedDeathCertificateImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server => CustomerReadySettle call", () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kCall;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCustomerReadyToSettle, "", []);
      recordPtpEntity.selectedConsentLetterImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server => CustomerReadySettle Visit", () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCustomerReadyToSettle, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectedVehicleSeenOption = kYes;
      recordPtpEntity.selectedConsentLetterImages = [
        XFile("test/resources/test_image.png")
      ];
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server => WillNotPayVisit", () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kWillNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kWillNotPayVehicleTheftStolen, "", "", 0, false, false, false);
      recordPtpEntity.selectedVehicleSeenOption = kYes;
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server => WillNotPayVisit With kVehicleAccident",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kWillNotPay, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kVehicleAccident, "", "", 0, false, false, false);
      recordPtpEntity.selectedVehicleSeenOption = kYes;
      recordPtpEntity.selectedVehicleInsuranceImages = [
        XFile("test/resources/test_image.png")
      ];

      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => CustomerNonContactableVisit With kDoorLocked[SelectedProofOfImages]",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCustomerNonContactble, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kDoorLocked, "", "", 0, false, false, false);
      recordPtpEntity.selectProofOfVisitEntity =
          ConfigurationsDataCommonEntity(kOther);
      recordPtpEntity.selectedProofOfImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => CustomerNonContactableVisit With kDoorLocked[SelectedVehicleImages]",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCustomerNonContactble, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kDoorLocked, "", "", 0, false, false, false);
      recordPtpEntity.selectedVehicleSeenOption = kYes;
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test(
        "Upload Images to S3 server => CustomerNonContactableVisit With kCustomerNotAvailableAddress",
        () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCustomerNonContactble, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kCustomerNotAvailableAddress, "", "", 0, false, false, false);
      recordPtpEntity.selectedVehicleSeenOption = kYes;
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server with default", () async {
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity("", "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kDoorLocked, "", "", 0, false, false, false);
      recordPtpEntity.selectedVehicleSeenOption = kYes;
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              responseModel, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Success);
    });

    test("Upload Images to S3 server => Failure", () async {
      MediaUploadResponseModel failureResponse = MediaUploadResponseModel(
          status: "failure", mediaUploadResponseData: null);
      RecordPtpEntity recordPtpEntity = RecordPtpEntity();
      recordPtpEntity.selectModeOfContact = kVisit;
      recordPtpEntity.selectDispositionEntity =
          DispositionDataOfflineModelEntity(kCollectPayment, "", []);
      recordPtpEntity.selectPersonContactedEntity =
          ConfigurationsDataCommonEntity("");
      recordPtpEntity.selectSubDispositionEntity =
          SubDispositionDataOfflineModelEntity(
              kDoorLocked, "", "", 0, false, false, false);
      recordPtpEntity.selectedVehicleSeenOption = kYes;
      recordPtpEntity.selectedVehicleImages = [
        XFile("test/resources/test_image.png")
      ];
      when(() => mockNetworkConnectivityInfo.isInternetAvailable())
          .thenAnswer((_) => Future.value(true));
      when(() => mockRecordPtpMomApi.uploadMediaFilesToS3(
              requestValues: uploadRequest))
          .thenAnswer((_) => Future.value(HttpResponse(
              failureResponse, Response(requestOptions: RequestOptions()))));
      // act
      var result =
          await cloudUploadRepositoryImpl.uploadMediaToS3(recordPtpEntity);
      //Assert
      expect(result.status, Status.Failure);
    });
  });
}
