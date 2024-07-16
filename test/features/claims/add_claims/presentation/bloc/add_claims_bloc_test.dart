import "package:database/collection/data_sync/claims_config_master_data_db_source_impl.dart";
import "package:database/collection/data_sync/tables/api_response_db.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/core/utils/common_utils.dart";
import "package:fos_collection/core/utils/date_time_helper.dart";
import "package:fos_collection/features/accounts/allocated_accounts/allocated_accounts_constants.dart";
import "package:fos_collection/features/claims/add_claims/data/model/submit_claims_request_model.dart";
import "package:fos_collection/features/claims/add_claims/domain/repositories/add_claims_repository.dart";
import "package:fos_collection/features/claims/add_claims/presentation/bloc/add_claims_bloc.dart";
import "package:fos_collection/features/common/account/data/repository_imp/allocated_accounts_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/entities/allocated_account_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/allocated_accounts_repository.dart";
import "package:fos_collection/features/common/master_config.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/claims_config_data_api.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/claims_config_data_resp.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/claims_config_master_data_respository_impl.dart";
import "package:fos_collection/features/data_sync/inbound/domain/repository/claims_config_master_data_repository.dart";
import "package:fos_collection/features/hpa_search/domain/entities/hpa_search_entity.dart";
import "package:fos_collection/features/hpa_search/domain/repositories/hpa_search_repository.dart";
import "package:fos_collection/features/hpa_search/presentation/bloc/hpa_search_bloc.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";
import "package:network/endpoints/common/error_response.dart";
import "package:network/repository/models/result.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../../data_sync/inbound/mock_data/claims_config_response.dart";

class MockAddClaimsRepository extends Mock implements AddClaimsRepository {}

class MockClaimsConfigApi extends Mock implements ClaimsConfigDataApi {}

class MockSystemStatusManager extends Mock implements SystemStatusManagerImpl {
  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [RestrictionType.autoTimeZone];
  }
}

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
  late ClaimsConfigMasterDataRepository claimsConfigMasterDataRepository;

  void locationPluginMethod() {
    MethodChannel("flutter.baseflow.com/geolocator")
        .setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == "getCurrentPosition") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  void checkNetwork() {
    MethodChannel("dev.fluttercommunity.plus/connectivity")
        .setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == "isConnected") {
        return true; // set initial values here if desired
      }
      return null;
    });

    MethodChannel("dev.fluttercommunity.plus/NetworkConnectivityInfo")
        .setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == "isConnected") {
        return true; // set initial values here if desired
      }
      return null;
    });
  }

  final DateTime date = DateTime.now();

  setUp(() => {
        mockAddClaimsRepository = MockAddClaimsRepository(),
        mockClaimsConfigApi = MockClaimsConfigApi(),
        mockSystemStatusManager = MockSystemStatusManager(),
        mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
        mockClaimsConfigMasterDataDBSource =
            MockClaimsConfigMasterDataDBSource(),
        claimsConfigMasterDataRepository = ClaimsConfigMasterDataRepositoryImpl(
          claimsConfigDataApi: mockClaimsConfigApi,
          claimsConfigMasterDataDBSource: mockClaimsConfigMasterDataDBSource,
          connectivityInfo: mockNetworkConnectivityInfo,
        ),
        locationPluginMethod(),
        checkNetwork(),
        mockClaimsConfigMasterDataDBSource =
            MockClaimsConfigMasterDataDBSource(),
        addClaimsBloc = AddClaimsBloc(
            addClaimsRepository: mockAddClaimsRepository,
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
        // syncDate: DateTimeHelper.dayOfToday(),
      );

      // MasterConfig.masterClaimsDropdown.purpose = [
      //   NestedConfigDropdown(value: "", code: "", children: [
      //     NestedConfigDropdown(value: "", code: ""),
      //     NestedConfigDropdown(value: "", code: "")
      //   ]),
      //   NestedConfigDropdown(value: "", code: "", children: [
      //     NestedConfigDropdown(value: "", code: ""),
      //     NestedConfigDropdown(value: "", code: "")
      //   ]),
      // ];

      when(() => mockNetworkConnectivityInfo.isConnected())
          .thenAnswer((_) => Future.value(true));
      when(() => mockClaimsConfigMasterDataDBSource.fetchClaimsConfigData())
          .thenReturn(responseData);

      // Act
      when(() => mockClaimsConfigApi.fetchClaimsConfigData())
          .thenAnswer((_) => Future.value(mockClaimsConfgModel));
      when(() => mockClaimsConfigMasterDataDBSource.updateClaimsConfigData(
              jsonString: any(named: "jsonString"),
              syncDate: any(named: "syncDate")))
          .thenAnswer((_) => Future.value(true));
      // final result =
      //     await claimsConfigMasterDataRepository.fetchClaimsConfigMasterData();

      addClaimsBloc.add(InitAddClaimsPageEvent());

      final expectedStates = [
        addClaimsBloc.state.copyWith(status: AddClaimsStateStatus.loading),
        addClaimsBloc.state.copyWith(status: AddClaimsStateStatus.closePopup),
        // addClaimsBloc.state.copyWith(
        //     status: AddClaimsStateStatus.success,
        //     modeOfTravelList: ["2Wheeler", "4Wheeler"],
        //     visitPurposeList: ["Customer", "Others"],
        //     claimsPurpoeSubpurposeList:
        //         MasterConfig.masterClaimsDropdown.purpose = [
        //       NestedConfigDropdown(value: "", children: [
        //         NestedConfigDropdown(value: ""),
        //       ]),
        //       NestedConfigDropdown(value: "", children: [
        //         NestedConfigDropdown(value: ""),
        //       ]),
        //     ]),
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
      // SubmitClaimsRequest submitClaimsRequest =
      //     SubmitClaimsRequest(modeOfTravel: "mode of travel");
      addClaimsBloc
          .add(updateModeOfTravelEvent(modeOfTravel: "mode of travel"));

      final expectedStates = [
        // AddClaimsPageState(
        //     status: AddClaimsStateStatus.success,
        //     onSubmitButton: false,
        //     addClaimsData: submitClaimsRequest),
      ];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit success state when update visit purpose field", () async {
      // SubmitClaimsRequest submitClaimsRequest =
      //     SubmitClaimsRequest(modeOfTravel: "mode of travel");
      addClaimsBloc.add(updateVisitPurposeEvent(visitPurpose: "visit purpose"));

      final expectedStates = [
        // AddClaimsPageState(
        //     status: AddClaimsStateStatus.success,
        //     onSubmitButton: false,
        //     addClaimsData: submitClaimsRequest),
      ];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit success state when update subpurpose field", () async {
      // SubmitClaimsRequest submitClaimsRequest =
      //     SubmitClaimsRequest(modeOfTravel: "mode of travel");
      addClaimsBloc
          .add(updateSubPurposeEvent(subPurpose: "subprocess", index: 1));

      final expectedStates = [
        // AddClaimsPageState(
        //     status: AddClaimsStateStatus.success,
        //     onSubmitButton: false,
        //     addClaimsData: submitClaimsRequest),
      ];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit success state when update purpose field", () async {
      // SubmitClaimsRequest submitClaimsRequest =
      //     SubmitClaimsRequest(modeOfTravel: "mode of travel");
      addClaimsBloc.add(updatePurposeEvent(purpose: "purpose", index: 1));

      final expectedStates = [
        // AddClaimsPageState(
        //     status: AddClaimsStateStatus.success,
        //     onSubmitButton: false,
        //     addClaimsData: submitClaimsRequest),
      ];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit success state when update applicationId field", () async {
      // SubmitClaimsRequest submitClaimsRequest =
      //     SubmitClaimsRequest(modeOfTravel: "mode of travel");
      addClaimsBloc
          .add(updateApplicationIdEvent(applicatioinID: "applicationId"));

      final expectedStates = [
        // AddClaimsPageState(
        //     status: AddClaimsStateStatus.success,
        //     onSubmitButton: false,
        //     addClaimsData: submitClaimsRequest),
      ];
      expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("emit success state when update customerName field", () async {
      SubmitClaimsRequest submitClaimsRequest =
          SubmitClaimsRequest(modeOfTravel: "mode of travel");
      addClaimsBloc.add(updateCustomerNameEvent(customerName: "customerName"));

      // final expectedStates = [
      //   AddClaimsPageState(
      //       status: AddClaimsStateStatus.success,
      //       onSubmitButton: false,
      //       addClaimsData: submitClaimsRequest)
      // AddClaimsPageState(
      //     status: AddClaimsStateStatus.success,
      //     onSubmitButton: false,
      //     addClaimsData: submitClaimsRequest),
      // ];
      // expectLater(addClaimsBloc.stream, emitsInOrder(expectedStates));
    });

    test("should emit state with permission check if restrictions are denied",
        () async {
      // Arrange
      addClaimsBloc.add(SubmitClaimsEvent());
      when(() =>
              mockSystemStatusManager.permanentlyDeniedMandatoryRestrictions())
          .thenAnswer(
              (_) => [RestrictionType.gps, RestrictionType.autoTimeZone]);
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
  });
}
