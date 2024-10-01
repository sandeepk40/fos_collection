import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/claims/add_claims/presentation/bloc/add_claims_bloc.dart";
import "package:bloc_test/bloc_test.dart" as bloc_test;
import "package:mocktail/mocktail.dart";

class AddClaimsBlocMock extends bloc_test
    .MockBloc<AddClaimsEvent, AddClaimsPageState> implements AddClaimsBloc {}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  // late MockAddClaimsRepository mockAddClaimsRepository;
  // late AddClaimsBloc addClaimsBloc;
  // late MockClaimsConfigApi mockClaimsConfigApi;
  // late MockSystemStatusManager mockSystemStatusManager;
  // late MockClaimsConfigMasterDataDBSource mockClaimsConfigMasterDataDBSource;
  // late MockNetworkConnectivityInfo mockNetworkConnectivityInfo;
  // late ClaimsConfigMasterDataRepository claimsConfigMasterDataRepository;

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

  setUp(
    () => {
      // mockAddClaimsRepository = MockAddClaimsRepository(),
      // mockClaimsConfigApi = MockClaimsConfigApi(),
      // mockSystemStatusManager = MockSystemStatusManager(),
      // mockNetworkConnectivityInfo = MockNetworkConnectivityInfo(),
      // mockClaimsConfigMasterDataDBSource = MockClaimsConfigMasterDataDBSource(),
      // claimsConfigMasterDataRepository = ClaimsConfigMasterDataRepositoryImpl(
      //   claimsConfigDataApi: mockClaimsConfigApi,
      //   claimsConfigMasterDataDBSource: mockClaimsConfigMasterDataDBSource,
      //   connectivityInfo: mockNetworkConnectivityInfo,
      // ),
      locationPluginMethod(),
      checkNetwork(),
      // mockClaimsConfigMasterDataDBSource = MockClaimsConfigMasterDataDBSource(),
      // addClaimsBloc = AddClaimsBloc(
      //   addClaimsRepository: mockAddClaimsRepository,
      //   systemStatusManager: mockSystemStatusManager,
      //   claimsConfigMasterDataRepository: claimsConfigMasterDataRepository,
      // )
    },
  );

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets("Add Claims Screen Initial State", (WidgetTester tester) async {
    // try {
    //   var responseData = ApiResponseDB(
    //     "",
    //     rawJson: "",
    //     // syncDate: DateTimeHelper.dayOfToday(),
    //   );
    //   when(() => mockNetworkConnectivityInfo.isConnected())
    //       .thenAnswer((_) => Future.value(true));
    //   when(() => mockClaimsConfigMasterDataDBSource.fetchClaimsConfigData())
    //       .thenReturn(responseData);

    //   // Act
    //   when(() => mockClaimsConfigApi.fetchClaimsConfigData())
    //       .thenAnswer((_) => Future.value(mockClaimsConfgModel));
    //   when(() => mockClaimsConfigMasterDataDBSource.updateClaimsConfigData(
    //           jsonString: any(named: "jsonString"),
    //           syncDate: any(named: "syncDate")))
    //       .thenAnswer((_) => Future.value(true));
    //   final TestableWidgetWrapper widget = TestableWidgetWrapper(
    //     childWidget: BlocProvider<AddClaimsBloc>(
    //       create: (_) => addClaimsBloc,
    //       child: AddClaimsScreen(),
    //     ),
    //   );
    //   await tester.pumpWidget(widget);
    // } catch (e) {
    //   debugPrint(e.toString());
    // }

    // await tester.binding.setSurfaceSize(Size(1064, 768));
    // await tester.pumpAndSettle(const Duration(milliseconds: 400));
    // expect(find.byKey(AddClaimsWidgetKeys.scaffold), findsOneWidget);
  });
}
