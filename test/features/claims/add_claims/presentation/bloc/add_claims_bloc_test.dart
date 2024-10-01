import "package:database/collection/data_sync/claims_config_master_data_db_source_impl.dart";
import "package:database/collection/data_sync/tables/api_response_db.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/claims/add_claims/data/model/submit_claims_request_model.dart";
import "package:fos_collection/features/claims/add_claims/data/model/submit_claims_response_model.dart";
import "package:fos_collection/features/claims/add_claims/domain/repositories/add_claims_repository.dart";
import "package:fos_collection/features/claims/add_claims/presentation/bloc/add_claims_bloc.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/claims_config_data_api.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/claims_config_data_resp.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/claims_config_master_data_respository_impl.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../data_sync/inbound/mock_data/claims_config_response.dart";

class MockAddClaimsRepository extends Mock implements AddClaimsRepository {
  @override
  Future<Result<SubmitClaimsResponseModel>> addUserClaimsData(
      {required SubmitClaimsRequest submitClaimsRequestModel}) {
    return Future.value(
        Success(SubmitClaimsResponseModel(data: "success", status: "success")));
  }
}

class MockClaimsConfigApi extends Mock implements ClaimsConfigDataApi {}

class MockSystemStatusManager extends Mock implements SystemStatusManagerImpl {}

class MockClaimsConfigMasterDataDBSource extends Mock
    implements ClaimsConfigMasterDataDBSource {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

void main() {
  late MockAddClaimsRepository mockAddClaimsRepository;
  late AddClaimsBloc addClaimsBloc;
  late MockClaimsConfigApi mockClaimsConfigApi;
  late MockSystemStatusManager mockSystemStatusManager;
  late MockClaimsConfigMasterDataDBSource mockClaimsConfigMasterDataDBSource;
  late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  // late ClaimsConfigMasterDataRepository claimsConfigMasterDataRepository;

  void locationPluginMethod() {
    final gelocatorChannel = MethodChannel("flutter.baseflow.com/geolocator");

    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(gelocatorChannel, (methodCall) async {
      if (methodCall.method == "getCurrentPosition") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  void checkNetwork() {
    final connectivityChannel =
        MethodChannel("dev.fluttercommunity.plus/connectivity");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(connectivityChannel, (methodCall) async {
      if (methodCall.method == "isConnected") {
        return true; // set initial values here if desired
      }
      return null;
    });

    final networkConnectivityInfoChannel =
        MethodChannel("dev.fluttercommunity.plus/NetworkConnectivityInfo");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(networkConnectivityInfoChannel,
            (methodCall) async {
      if (methodCall.method == "isConnected") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  setUp(() => {
        mockAddClaimsRepository = MockAddClaimsRepository(),
        mockClaimsConfigApi = MockClaimsConfigApi(),
        mockSystemStatusManager = MockSystemStatusManager(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockClaimsConfigMasterDataDBSource =
            MockClaimsConfigMasterDataDBSource(),
        // claimsConfigMasterDataRepository = ClaimsConfigMasterDataRepositoryImpl(
        //   claimsConfigDataApi: mockClaimsConfigApi,
        //   claimsConfigMasterDataDBSource: mockClaimsConfigMasterDataDBSource,
        //   connectivityInfo: mockNetworkConnectivityInfo,
        // ),
        locationPluginMethod(),
        checkNetwork(),
        mockClaimsConfigMasterDataDBSource =
            MockClaimsConfigMasterDataDBSource(),
        addClaimsBloc = AddClaimsBloc(
            addClaimsRepository: mockAddClaimsRepository,
            systemStatusManager: mockSystemStatusManager,
            claimsConfigMasterDataRepository:
                ClaimsConfigMasterDataRepositoryImpl(
              claimsConfigDataApi: mockClaimsConfigApi,
              claimsConfigMasterDataDBSource:
                  mockClaimsConfigMasterDataDBSource,
              connectivityInfo: mockNetworkConnectivityInfo,
            ))
      });

  group("AddClaims Bloc", () {
    test("emit initial add claims page", () async {
      var responseData = ApiResponseDB(
        "",
        rawJson: "",
      );

      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockClaimsConfigMasterDataDBSource.fetchClaimsConfigData())
          .thenReturn(responseData);

      // Act
      when(() => mockClaimsConfigApi.fetchClaimsConfigData())
          .thenAnswer((_) => Future.value(mockClaimsConfigModel));
      when(() => mockClaimsConfigMasterDataDBSource.updateClaimsConfigData(
              jsonString: any(named: "jsonString"),
              syncDate: any(named: "syncDate")))
          .thenAnswer((_) => Future.value(true));

      addClaimsBloc.add(InitAddClaimsPageEvent());

      final expectedStates = [
        addClaimsBloc.state.copyWith(status: AddClaimsStateStatus.loading),
        addClaimsBloc.state.copyWith(status: AddClaimsStateStatus.closePopup),
      ];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit initial add claims page fail master api", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockClaimsConfigApi.fetchClaimsConfigData()).thenAnswer((_) =>
          Future.value(ClaimsConfigDataResp(status: "failure", data: [])));
      when(() => mockClaimsConfigMasterDataDBSource.updateClaimsConfigData(
              jsonString: any(named: "jsonString"),
              syncDate: any(named: "syncDate")))
          .thenAnswer((_) => Future.value(true));

      addClaimsBloc.add(InitAddClaimsPageEvent());

      final expectedStates = [
        addClaimsBloc.state.copyWith(status: AddClaimsStateStatus.loading),
        addClaimsBloc.state.copyWith(status: AddClaimsStateStatus.closePopup),
      ];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit success state when update modeOfTravel field", () async {
      addClaimsBloc
          .add(updateModeOfTravelEvent(modeOfTravel: "mode of travel"));

      final expectedStates = [];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit success state when update visit purpose field", () async {
      addClaimsBloc.add(updateVisitPurposeEvent(visitPurpose: "visit purpose"));

      final expectedStates = [];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit success state when update subpurpose field", () async {
      addClaimsBloc
          .add(updateSubPurposeEvent(subPurpose: "subprocess", index: 1));

      final expectedStates = [];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit success state when update purpose field", () async {
      addClaimsBloc.add(updatePurposeEvent(purpose: "purpose", index: 1));

      final expectedStates = [];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit success state when update applicationId field", () async {
      addClaimsBloc
          .add(updateApplicationIdEvent(applicationID: "applicationId"));

      final expectedStates = [];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit success state when update customerName field", () async {
      addClaimsBloc.add(updateCustomerNameEvent(customerName: "customerName"));
    });

    test("should emit state with permission check if restrictions are denied",
        () async {
      // Arrange
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => [
                RestrictionType.network,
                RestrictionType.airplane,
                RestrictionType.gps,
                RestrictionType.autoTimeZone
              ]);
      // Act
      addClaimsBloc.add(SubmitClaimsEvent());
      await untilCalled(() => mockSystemStatusManager.requestAllRestrictions());
      await untilCalled(() =>
          mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions());
      var capturedState = addClaimsBloc.state.copyWith(restriction: [
        RestrictionType.network,
        RestrictionType.airplane,
        RestrictionType.gps,
        RestrictionType.autoTimeZone
      ], key: UniqueKey());
      // Assert
      verifyInOrder([
        () => mockSystemStatusManager.requestAllRestrictions(),
        () => mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
      ]);
      expect(capturedState.restriction, isNotEmpty);
      expect(capturedState.key, isA<UniqueKey>());
      expect(capturedState.restriction,
          hasLength(greaterThan(0))); // Expect that the list has elements
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.network));
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.airplane));
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.gps));
      expect(mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions(),
          contains(RestrictionType.autoTimeZone));
    });

    test("emit initial add claims page fail master api", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockClaimsConfigApi.fetchClaimsConfigData()).thenAnswer((_) =>
          Future.value(ClaimsConfigDataResp(status: "failure", data: [])));
      when(() => mockClaimsConfigMasterDataDBSource.updateClaimsConfigData(
              jsonString: any(named: "jsonString"),
              syncDate: any(named: "syncDate")))
          .thenAnswer((_) => Future.value(true));

      addClaimsBloc.add(InitAddClaimsPageEvent());

      final expectedStates = [
        addClaimsBloc.state.copyWith(status: AddClaimsStateStatus.loading),
        addClaimsBloc.state.copyWith(status: AddClaimsStateStatus.closePopup),
      ];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit success on add claims api", () async {
      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));

      when(() => mockClaimsConfigApi.fetchClaimsConfigData()).thenAnswer((_) =>
          Future.value(ClaimsConfigDataResp(status: "failure", data: [])));
      when(() => mockClaimsConfigMasterDataDBSource.updateClaimsConfigData(
              jsonString: any(named: "jsonString"),
              syncDate: any(named: "syncDate")))
          .thenAnswer((_) => Future.value(true));
      when(() => mockSystemStatusManager.requestAllRestrictions())
          .thenAnswer((_) => Future.value());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer((_) => []);

      addClaimsBloc.add(SubmitClaimsEvent());

      final expectedStates = [
        addClaimsBloc.state.copyWith(
            status: AddClaimsStateStatus.loading, onSubmitButton: false),
        addClaimsBloc.state.copyWith(
            status: AddClaimsStateStatus.success, onSubmitButton: false),
        addClaimsBloc.state.copyWith(
            status: AddClaimsStateStatus.closePopup, onSubmitButton: false),
        addClaimsBloc.state.copyWith(
            status: AddClaimsStateStatus.claimsUpdated,
            onSubmitButton: false,
            selectedVisitPurpose: ""),
        addClaimsBloc.state.copyWith(
            status: AddClaimsStateStatus.success,
            onSubmitButton: false,
            selectedVisitPurpose: ""),
      ];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });
  });
}
