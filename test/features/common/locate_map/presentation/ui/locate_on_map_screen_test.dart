import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:flutter/cupertino.dart";
import "package:flutter/services.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/locate_map/locate_on_map_widget_keys.dart";
import "package:fos_collection/features/common/locate_map/presentation/bloc/locate_on_map_bloc.dart";
import "package:fos_collection/features/common/locate_map/presentation/ui/locate_on_map_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../testable_widget_wrapper.dart";
import "../../mock_data/mock_locate_map_datasource.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void checkNetwork() {
  final connectivityChannel =
      MethodChannel("dev.fluttercommunity.plus/connectivity");

  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(connectivityChannel, (methodCall) async {
    if (methodCall.method == "isConnected") {
      return true; // set initial values here if desired
    }
    return "isConnected";
  });
  final networkConnectivityInfoChannel =
      MethodChannel("dev.fluttercommunity.plus/NetworkConnectivityInfo");
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(networkConnectivityInfoChannel,
          (methodCall) async {
    if (methodCall.method == "isConnected") {
      return true; // set initial values here if desired
    }
    return "isConnected";
  });
}

void geoCodingMocking() {
  final gecodingChannel =
      MethodChannel("flutter.baseflow.com/geocoding", StandardMethodCodec());
  TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(gecodingChannel, (methodCall) async {
    return null;
  });
}

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    checkNetwork();
    geoCodingMocking();
  });

  testWidgets("Initial Launch", (WidgetTester tester) async {
    final LocateOnMapBloc addAddressBloc = LocateOnMapBloc();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<LocateOnMapBloc>(
        create: (_) => addAddressBloc,
        child: LocateOnMapView(
          locateOnMapScreenActions: MockLocateOnMapScreenActions(),
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(LocateOnMapWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("Add Address Initial Launch", (WidgetTester tester) async {
    final LocateOnMapBloc addAddressBloc = LocateOnMapBloc();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<LocateOnMapBloc>(
        create: (_) => addAddressBloc,
        child: LocateOnMapScreen(
          locateOnMapScreenActions: MockLocateOnMapScreenActions(),
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(LocateOnMapWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("Currrent Location on Map Event", (WidgetTester tester) async {
    final LocateOnMapBloc addAddressBloc =
        LocateOnMapBloc(geocodingPlatform: MockGeocoding());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<LocateOnMapBloc>(
        create: (_) => addAddressBloc,
        child: LocateOnMapView(
          locateOnMapScreenActions: MockLocateOnMapScreenActions(),
        ),
      ),
    );

    addAddressBloc.add(UpdateLocationOnMap());

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(LocateOnMapWidgetKeys.loader), findsOneWidget);
    expect(find.byKey(LocateOnMapWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("On Tap Back Button", (WidgetTester tester) async {
    final LocateOnMapBloc addAddressBloc =
        LocateOnMapBloc(geocodingPlatform: MockGeocoding());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<LocateOnMapBloc>(
        create: (_) => addAddressBloc,
        child: LocateOnMapView(
          locateOnMapScreenActions: MockLocateOnMapScreenActions(),
        ),
      ),
    );

    addAddressBloc.add(UpdateLocationOnMap(latitude: 30.56, longitude: 76.60));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(LocateOnMapWidgetKeys.scaffold), findsOneWidget);

    final backIcon = find.byIcon(FOSIcons.back_icon).first;
    expect(backIcon, findsOneWidget);
    await tester.tap(backIcon);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });

  testWidgets("Update Location on Map Event", (WidgetTester tester) async {
    final LocateOnMapBloc addAddressBloc =
        LocateOnMapBloc(geocodingPlatform: MockGeocoding());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<LocateOnMapBloc>(
        create: (_) => addAddressBloc,
        child: LocateOnMapView(
          locateOnMapScreenActions: MockLocateOnMapScreenActions(),
        ),
      ),
    );

    addAddressBloc.add(UpdateLocationOnMap(latitude: 30.56, longitude: 76.60));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(LocateOnMapWidgetKeys.scaffold), findsOneWidget);
  });

  testWidgets("Confirm Button on Tap Event", (WidgetTester tester) async {
    final LocateOnMapBloc addAddressBloc =
        LocateOnMapBloc(geocodingPlatform: MockGeocoding());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<LocateOnMapBloc>(
        create: (_) => addAddressBloc,
        child: LocateOnMapView(
          locateOnMapScreenActions: MockLocateOnMapScreenActions(),
        ),
      ),
    );

    addAddressBloc.add(UpdateLocationOnMap(latitude: 30.56, longitude: 76.60));

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byKey(LocateOnMapWidgetKeys.scaffold), findsOneWidget);

    final confirmButton = find.byType(FilledButtonWidget).first;
    expect(confirmButton, findsOneWidget);
    await tester.tap(confirmButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
  });
}
