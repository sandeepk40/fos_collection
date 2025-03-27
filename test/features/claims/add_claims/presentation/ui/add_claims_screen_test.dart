import "dart:convert";

import "package:database/collection/data_sync/claims_config_master_data_db_source_impl.dart";
import "package:database/collection/data_sync/outbound_sync_event_db_source_impl.dart";
import "package:database/collection/data_sync/tables/api_response_db.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/dialog_box/dialog_box_widget.dart";
import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_constants.dart";
import "package:fos_collection/features/claims/add_claims/data/datasource/add_claims_api.dart";
import "package:fos_collection/features/claims/add_claims/data/model/submit_claims_request_model.dart";
import "package:fos_collection/features/claims/add_claims/data/model/submit_claims_response_model.dart";
import "package:fos_collection/features/claims/add_claims/data/repository_impl/add_claims_repository_impl.dart";
import "package:fos_collection/features/claims/add_claims/presentation/bloc/add_claims_bloc.dart";
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:fos_collection/features/claims/add_claims/presentation/ui/add_claims_screen.dart";
import "package:fos_collection/features/data_sync/inbound/data/datasource/claims_config_data_api.dart";
import "package:fos_collection/features/data_sync/inbound/data/models/claims_config_data_resp.dart";
import "package:fos_collection/features/data_sync/inbound/data/repository_impl/claims_config_master_data_respository_impl.dart";
import "package:fos_collection/features/widgets/custom_dialog_box_widget.dart";
import "package:fos_mobile_common/fos_mobile_common.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:storage/storage_manager.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../../../data_sync/inbound/mock_data/claims_config_response.dart";
import "../bloc/add_claims_bloc_test.dart";

class AddClaimsBlocMock extends bloc_test
    .MockBloc<AddClaimsEvent, AddClaimsPageState> implements AddClaimsBloc {}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

//-------Add claims API -----
class MockAddClaimsSuccessApi extends Mock implements AddClaimsApi {
  @override
  Future<SubmitClaimsResponseModel> addClaimsDetails(
      {required SubmitClaimsRequest submitClaimsRequestModel}) async {
    final value = SubmitClaimsResponseModel.fromJson(
        json.decode('''{"status":"success","data":"Submitted"}'''));

    return Future.value(value);
  }
}

class MockOutboundSyncEventDBSource extends Mock
    implements OutboundSyncEventDBSource {}

class MockAddClaimsFailedApi extends Mock implements AddClaimsApi {
  @override
  Future<SubmitClaimsResponseModel> addClaimsDetails(
      {required SubmitClaimsRequest submitClaimsRequestModel}) async {
    final value = SubmitClaimsResponseModel.fromJson(json.decode('''{
    "status": "failure",
    "data": null }'''));
    return Future.value(value);
  }
}

//-------Add claims API -----

//-- Claims master config api--------
class MockClaimsConfigDataScreenSuccessApi extends Mock
    implements ClaimsConfigDataApi {
  @override
  Future<ClaimsConfigDataResp> fetchClaimsConfigData() {
    final value = ClaimsConfigDataResp.fromJson(json.decode(jsonStringConfig));
    return Future.value(value);
  }
}

class MockClaimsConfigDataScreenFailedApi extends Mock
    implements ClaimsConfigDataApi {
  @override
  Future<ClaimsConfigDataResp> fetchClaimsConfigData() {
    final value = ClaimsConfigDataResp.fromJson(json.decode('''{
    "status": "failure",
    "data": null }'''));
    return Future.value(value);
  }
}

//-- Claims master config SUCCESS api--------

// class MockClaimsConfigMasterDataSuccessRepository extends Mock
//     implements ClaimsConfigMasterDataRepository {
//   @override
//   Future<bool> fetchClaimsConfigMasterData() {
//     return Future.value(true);
//   }
// }

// class MockClaimsConfigMasterDataFailedRepository extends Mock
//     implements ClaimsConfigMasterDataRepository {
//   @override
//   Future<bool> fetchClaimsConfigMasterData() {
//     return Future.value(false);
//   }
// }

//-- Claims master config database--------

class MockAllocatedAccountSyncDBSourceImplSuccessScreen extends Mock
    implements ClaimsConfigMasterDataDBSource {
  var responseData = ApiResponseDB(
    "fetchClaimsMasterConfigData",
    rawJson: jsonStringConfig,
    syncDate: DateTime(2024, 11, 8),
  );

  @override
  ApiResponseDB? fetchClaimsConfigData() {
    return responseData;
  }

  @override
  Future<bool> updateClaimsConfigData(
      {String? jsonString, required DateTime syncDate}) async {
    return true;
  }
}

class MockClaimsConfigMasterDataRepositoryImpl extends Mock
    implements ClaimsConfigMasterDataRepositoryImpl {}

class MockAllocatedAccountSyncDBSourceImplFailedScreen extends Mock
    implements ClaimsConfigMasterDataDBSource {
  @override
  ApiResponseDB? fetchClaimsConfigData() {
    return ApiResponseDB(
      "fetchClaimsMasterConfigData",
      rawJson: "",
      syncDate: DateTime(
              DateTime.now().year, DateTime.now().month, DateTime.now().day)
          .toLocal(),
    );
  }

  @override
  Future<bool> updateClaimsConfigData(
      {String? jsonString, required DateTime syncDate}) async {
    return false;
  }
}

//-- Claims master config database--------

class MockStorage extends Mock implements Storage {
  @override
  Future getItem({required String key}) {
    return Future.value("");
  }
}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }

  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}

class MockSystemStatusManagerData extends Mock
    implements SystemStatusManagerImpl {
  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [];
  }

  @override
  Future<void> requestAllRestrictions() {
    return Future.value();
  }
}

class MockRecordPtpSystemStatusManagerDataWithOption extends Mock
    implements SystemStatusManagerImpl {
  @override
  List<RestrictionType> permanentlyDeniedMandatoryRestrictions() {
    return [RestrictionType.autoTimeZone];
  }

  @override
  Future<void> requestAllRestrictions() {
    return Future.value();
  }
}

void main() {
  void locationPluginMethod() {
    final geolocatorChannel = MethodChannel("flutter.baseflow.com/geolocator");
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(geolocatorChannel, (methodCall) async {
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
  }

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    locationPluginMethod();
    checkNetwork();
  });

  testWidgets("Add Claims Screen Intial State", (WidgetTester tester) async {
    // final   ClaimsConfigMasterDataRepositoryImpl

    final AddClaimsRepositoryImpl addClaimsRepositoryImpl =
        AddClaimsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            dataSource: MockOutboundSyncEventDBSource(),
            addClaimsApi: MockAddClaimsSuccessApi());

    final ClaimsConfigMasterDataRepositoryImpl
        claimsConfigMasterDataRepositoryImpl =
        ClaimsConfigMasterDataRepositoryImpl(
            connectivityInfo: MockNetworkConnectivityInfo(),
            claimsConfigMasterDataDBSource:
                MockAllocatedAccountSyncDBSourceImplSuccessScreen(),
            claimsConfigDataApi: MockClaimsConfigDataScreenSuccessApi());

    AddClaimsBloc addClaimsBloc = AddClaimsBloc(
        addClaimsRepository: addClaimsRepositoryImpl,
        systemStatusManager: MockSystemStatusManager(),
        claimsConfigMasterDataRepository: claimsConfigMasterDataRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddClaimsBloc>(
        create: (_) => addClaimsBloc..add(InitAddClaimsPageEvent()),
        child: AddClaimsView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(AddClaimsView), findsWidgets);
    expect(find.byType(PopScope).first, findsOneWidget);
  });

  testWidgets("Add Claims Screen Initial Failed State",
      (WidgetTester tester) async {
    final AddClaimsRepositoryImpl addClaimsRepositoryImpl =
        AddClaimsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            dataSource: MockOutboundSyncEventDBSource(),
            addClaimsApi: MockAddClaimsSuccessApi());

    final ClaimsConfigMasterDataRepositoryImpl
        claimsConfigMasterDataRepositoryImpl =
        ClaimsConfigMasterDataRepositoryImpl(
            connectivityInfo: MockNetworkConnectivityInfo(),
            claimsConfigMasterDataDBSource:
                MockAllocatedAccountSyncDBSourceImplFailedScreen(),
            claimsConfigDataApi: MockClaimsConfigDataScreenFailedApi());

    AddClaimsBloc addClaimsBloc = AddClaimsBloc(
        addClaimsRepository: addClaimsRepositoryImpl,
        systemStatusManager: MockSystemStatusManager(),
        claimsConfigMasterDataRepository: claimsConfigMasterDataRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddClaimsBloc>(
        create: (_) => addClaimsBloc..add(InitAddClaimsPageEvent()),
        child: AddClaimsView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(AddClaimsView), findsWidgets);
  });

  testWidgets(
      "Add Claims Screen Select Dropdowns and inputs with Others and submit claims ",
      (WidgetTester tester) async {
    final AddClaimsRepositoryImpl addClaimsRepositoryImpl =
        AddClaimsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            dataSource: MockOutboundSyncEventDBSource(),
            addClaimsApi: MockAddClaimsSuccessApi());

    final ClaimsConfigMasterDataRepositoryImpl
        claimsConfigMasterDataRepositoryImpl =
        ClaimsConfigMasterDataRepositoryImpl(
            connectivityInfo: MockNetworkConnectivityInfo(),
            claimsConfigMasterDataDBSource:
                MockAllocatedAccountSyncDBSourceImplSuccessScreen(),
            claimsConfigDataApi: MockClaimsConfigDataScreenSuccessApi());

    AddClaimsBloc addClaimsBloc = AddClaimsBloc(
        addClaimsRepository: addClaimsRepositoryImpl,
        systemStatusManager: MockSystemStatusManagerData(),
        claimsConfigMasterDataRepository: claimsConfigMasterDataRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddClaimsBloc>(
        create: (_) => addClaimsBloc..add(InitAddClaimsPageEvent()),
        child: AddClaimsView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(AddClaimsView), findsWidgets);

    final modeOfTravelDropDownWidget =
        find.byKey(Key(ClaimsConstants.kModeOfTravel));
    expect(modeOfTravelDropDownWidget, findsOneWidget);
    await tester.tap(modeOfTravelDropDownWidget);
    await tester.pumpAndSettle();

    final modeOfTravelDropdownItem = find.text("4 Wheeler").last;
    await tester.tap(modeOfTravelDropdownItem);
    await tester.pumpAndSettle();

    final visitPurposeDropDownWidget =
        find.byKey(Key(ClaimsConstants.kVisitPurpose));
    expect(visitPurposeDropDownWidget, findsOneWidget);
    await tester.tap(visitPurposeDropDownWidget);
    await tester.pumpAndSettle();

    final visitPurposeDropdownItem = find.text("Others").first;
    await tester.tap(visitPurposeDropdownItem);
    await tester.pumpAndSettle();

    final purposeDropDownWidget = find.byKey(Key(ClaimsConstants.kPurpose));
    expect(purposeDropDownWidget, findsOneWidget);
    await tester.tap(purposeDropDownWidget);
    await tester.pumpAndSettle();

    final purposeDropdownItem = find.text("PDC Collection").first;
    await tester.tap(purposeDropdownItem);
    await tester.pumpAndSettle();

    final subPurposeDropDownWidget =
        find.byKey(Key(ClaimsConstants.kSubPurpose));
    expect(subPurposeDropDownWidget, findsOneWidget);
    await tester.tap(subPurposeDropDownWidget);
    await tester.pumpAndSettle();

    final subPurposeDropdownItem =
        find.text("2  sub purpose of pdd colln").first;
    await tester.tap(subPurposeDropdownItem);
    await tester.pumpAndSettle();

    final confirmButton = find.byType(FilledButtonWidget);
    expect(confirmButton, findsOneWidget);
    // // Tap on Submit button
    await tester.tap(confirmButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    final customDialogConfirmButton = find.byType(CustomDialogBoxWidget);
    expect(customDialogConfirmButton, findsOneWidget);

    await tester.tap(customDialogConfirmButton, warnIfMissed: false);
    final submittedConfirmButton = find.text("OK");
    await tester.tap(submittedConfirmButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Add Claims Screen Select Dropdowns and inputs with Customers and submit claims ",
      (WidgetTester tester) async {
    final AddClaimsRepositoryImpl addClaimsRepositoryImpl =
        AddClaimsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            dataSource: MockOutboundSyncEventDBSource(),
            addClaimsApi: MockAddClaimsSuccessApi());

    final ClaimsConfigMasterDataRepositoryImpl
        claimsConfigMasterDataRepositoryImpl =
        ClaimsConfigMasterDataRepositoryImpl(
            connectivityInfo: MockNetworkConnectivityInfo(),
            claimsConfigMasterDataDBSource:
                MockAllocatedAccountSyncDBSourceImplSuccessScreen(),
            claimsConfigDataApi: MockClaimsConfigDataScreenSuccessApi());

    AddClaimsBloc addClaimsBloc = AddClaimsBloc(
        addClaimsRepository: addClaimsRepositoryImpl,
        systemStatusManager: MockSystemStatusManagerData(),
        claimsConfigMasterDataRepository: claimsConfigMasterDataRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddClaimsBloc>(
        create: (_) => addClaimsBloc..add(InitAddClaimsPageEvent()),
        child: AddClaimsView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(AddClaimsView), findsWidgets);

    final modeOfTravelDropDownWidget =
        find.byKey(Key(ClaimsConstants.kModeOfTravel));
    expect(modeOfTravelDropDownWidget, findsOneWidget);
    await tester.tap(modeOfTravelDropDownWidget);
    await tester.pumpAndSettle();

    final modeOfTravelDropdownItem = find.text("4 Wheeler").last;
    await tester.tap(modeOfTravelDropdownItem);
    await tester.pumpAndSettle();

    final visitPurposeDropDownWidget =
        find.byKey(Key(ClaimsConstants.kVisitPurpose));
    expect(visitPurposeDropDownWidget, findsOneWidget);
    await tester.tap(visitPurposeDropDownWidget);
    await tester.pumpAndSettle();

    final visitPurposeDropdownItem = find.text("Customer").first;
    await tester.tap(visitPurposeDropdownItem);
    await tester.pumpAndSettle();

    final purposeDropDownWidget = find.byKey(Key(ClaimsConstants.kPurpose));
    expect(purposeDropDownWidget, findsOneWidget);
    await tester.tap(purposeDropDownWidget);
    await tester.pumpAndSettle();

    final purposeDropdownItem = find.text("PDC Collection").first;
    await tester.tap(purposeDropdownItem);
    await tester.pumpAndSettle();

    final subPurposeDropDownWidget =
        find.byKey(Key(ClaimsConstants.kSubPurpose));
    expect(subPurposeDropDownWidget, findsOneWidget);
    await tester.tap(subPurposeDropDownWidget);
    await tester.pumpAndSettle();

    final subPurposeDropdownItem =
        find.text("2  sub purpose of pdd colln").first;
    await tester.tap(subPurposeDropdownItem);
    await tester.pumpAndSettle();

    final confirmButton = find.byType(FilledButtonWidget);
    expect(confirmButton, findsOneWidget);
    // // Tap on Submit button
    await tester.tap(confirmButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });

  testWidgets(
      "Add Claims Screen Select Dropdowns and inputs with Others and submit claims ",
      (WidgetTester tester) async {
    final AddClaimsRepositoryImpl addClaimsRepositoryImpl =
        AddClaimsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfo(),
            dataSource: MockOutboundSyncEventDBSource(),
            addClaimsApi: MockAddClaimsFailedApi());

    final ClaimsConfigMasterDataRepositoryImpl
        claimsConfigMasterDataRepositoryImpl =
        ClaimsConfigMasterDataRepositoryImpl(
            connectivityInfo: MockNetworkConnectivityInfo(),
            claimsConfigMasterDataDBSource:
                MockAllocatedAccountSyncDBSourceImplSuccessScreen(),
            claimsConfigDataApi: MockClaimsConfigDataScreenSuccessApi());

    AddClaimsBloc addClaimsBloc = AddClaimsBloc(
        addClaimsRepository: addClaimsRepositoryImpl,
        systemStatusManager: MockSystemStatusManagerData(),
        claimsConfigMasterDataRepository: claimsConfigMasterDataRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<AddClaimsBloc>(
        create: (_) => addClaimsBloc..add(InitAddClaimsPageEvent()),
        child: AddClaimsView(),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(AddClaimsView), findsWidgets);

    final modeOfTravelDropDownWidget =
        find.byKey(Key(ClaimsConstants.kModeOfTravel));
    expect(modeOfTravelDropDownWidget, findsOneWidget);
    await tester.tap(modeOfTravelDropDownWidget);
    await tester.pumpAndSettle();

    final modeOfTravelDropdownItem = find.text("4 Wheeler").last;
    await tester.tap(modeOfTravelDropdownItem);
    await tester.pumpAndSettle();

    final visitPurposeDropDownWidget =
        find.byKey(Key(ClaimsConstants.kVisitPurpose));
    expect(visitPurposeDropDownWidget, findsOneWidget);
    await tester.tap(visitPurposeDropDownWidget);
    await tester.pumpAndSettle();

    addClaimsBloc.add(updateApplicationIdEvent(applicationID: "applicatId"));
    addClaimsBloc.add(updateCustomerNameEvent(customerName: "customerName"));

    final visitPurposeDropdownItem = find.text("Others").first;
    await tester.tap(visitPurposeDropdownItem);
    await tester.pumpAndSettle();

    final purposeDropDownWidget = find.byKey(Key(ClaimsConstants.kPurpose));
    expect(purposeDropDownWidget, findsOneWidget);
    await tester.tap(purposeDropDownWidget);
    await tester.pumpAndSettle();

    final purposeDropdownItem = find.text("PDC Collection").first;
    await tester.tap(purposeDropdownItem);
    await tester.pumpAndSettle();

    final subPurposeDropDownWidget =
        find.byKey(Key(ClaimsConstants.kSubPurpose));
    expect(subPurposeDropDownWidget, findsOneWidget);
    await tester.tap(subPurposeDropDownWidget);
    await tester.pumpAndSettle();

    final subPurposeDropdownItem =
        find.text("2  sub purpose of pdd colln").first;
    await tester.tap(subPurposeDropdownItem);
    await tester.pumpAndSettle();

    final confirmButton = find.byType(FilledButtonWidget);
    expect(confirmButton, findsOneWidget);
    // // Tap on Submit button
    await tester.tap(confirmButton, warnIfMissed: false);
    await tester.pumpAndSettle();

    ///
    // final pop = find.byType(PopScope);
    expect(find.byType(PopScope).first, findsOneWidget);
    expect(find.byType(DialogBoxWidget), findsOneWidget);
    final dialogBox = find.byType(DialogBoxWidget);
    expect(dialogBox, findsOneWidget);

    await tester.tap(dialogBox, warnIfMissed: false);
    final closeButton = find.text("Close");
    await tester.tap(closeButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });
}
