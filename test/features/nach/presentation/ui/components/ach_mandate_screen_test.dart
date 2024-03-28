import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/bottom_sheet_dropdown_widget.dart";
import "package:fos_collection/features/common/components/contact_number_list_widget.dart";
import "package:fos_collection/features/common/components/contact_numbers_widget.dart";
import "package:fos_collection/features/disposition/disposition_widget_keys.dart";
import "package:fos_collection/features/nach/data/repository_impl/ach_mandate_repository_impl.dart";
import "package:fos_collection/features/nach/nach_constants.dart";
import "package:fos_collection/features/nach/presentation/bloc/ach_mandate_bloc.dart";
import "package:fos_collection/features/nach/presentation/bloc/ach_mandate_event.dart";
import "package:fos_collection/features/nach/presentation/bloc/ach_mandate_state.dart";
import "package:fos_collection/features/nach/presentation/ui/ach_mandate_screen.dart";
import "package:fos_collection/features/nach/presentation/ui/components/ach_mandate_widget.dart";
import "package:fos_collection/features/nach/presentation/ui/components/penny_drop_dialog_widget.dart";
import "package:mocktail/mocktail.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../../mock_data/mock_ach_mandate_remote_data_source.dart";

void main() {
  late AchMandateRepositoryImpl achMandateRepositoryImpl;
  late MockNavigatorObserver mockNavigatorObserver;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    WidgetsFlutterBinding.ensureInitialized();
  });

  testWidgets("ACH Mandate Screen with Data", (WidgetTester tester) async {
    MockAchMandateSuccessApi mockAchMandateSuccessApi =
        MockAchMandateSuccessApi();

    achMandateRepositoryImpl = AchMandateRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      achMandateApi: mockAchMandateSuccessApi,
    );

    final ACHMandateBloc achMandateBloc =
        ACHMandateBloc(mandatoryRepository: achMandateRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ACHMandateBloc>(
        create: (_) => achMandateBloc
          ..add(ACHMandateInitialEvent(
              installmentAmount: 17000,
              listContactNumber: getContactNumbers())),
        child: ACHMandateView(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(ACHMandateView), findsWidgets);
  });

  testWidgets("ACH Mandate Screen with select options",
      (WidgetTester tester) async {
    MockAchMandateSuccessApi mockAchMandateSuccessApi =
        MockAchMandateSuccessApi();

    achMandateRepositoryImpl = AchMandateRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      achMandateApi: mockAchMandateSuccessApi,
    );

    final ACHMandateBloc achMandateBloc =
        ACHMandateBloc(mandatoryRepository: achMandateRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ACHMandateBloc>(
        create: (_) => achMandateBloc
          ..add(ACHMandateInitialEvent(
              installmentAmount: 17000,
              listContactNumber: getContactNumbers())),
        child: ACHMandateView(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(ACHMandateView), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(ACHMandateWidget), findsWidgets);
    final button = find.byType(Radio<String>).last;
    expect(button, findsOneWidget);
    await tester.tap(button);
    await tester.pumpAndSettle();
  });

  testWidgets("ACH Mandate Screen with Contact Selection",
      (WidgetTester tester) async {
    MockAchMandateSuccessApi mockAchMandateSuccessApi =
        MockAchMandateSuccessApi();

    achMandateRepositoryImpl = AchMandateRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      achMandateApi: mockAchMandateSuccessApi,
    );

    final ACHMandateBloc achMandateBloc =
        ACHMandateBloc(mandatoryRepository: achMandateRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ACHMandateBloc>(
        create: (_) => achMandateBloc
          ..add(ACHMandateInitialEvent(
              installmentAmount: 17000,
              listContactNumber: getContactNumbers())),
        child: ACHMandateView(
          listContactNumber: getContactNumbers(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(ACHMandateView), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    expect(find.byType(ContactNumbersWidget), findsOneWidget);
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheetDropDownWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final bottomSheetTap =
        find.byKey(RecordPTPWidgetKeys.bottomSheetContactNumberWidgetKey);
    expect(bottomSheetTap, findsOneWidget);
    await tester.tap(bottomSheetTap);
    await tester.pumpAndSettle();

    expect(find.byType(ContactNumberListWidget), findsOneWidget);
    await tester.pumpAndSettle();

    final contactItemTapped = find
        .byKey(RecordPTPWidgetKeys.contactNumberListItemTappedWidgetKey)
        .first;
    expect(contactItemTapped, findsOneWidget);
    await tester.tap(contactItemTapped);
    await tester.pumpAndSettle();
  });

  testWidgets("ACH Mandate Screen Proceed Button with EMandate",
      (WidgetTester tester) async {
    MockAchMandateSuccessApi mockAchMandateSuccessApi =
        MockAchMandateSuccessApi();

    achMandateRepositoryImpl = AchMandateRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      achMandateApi: mockAchMandateSuccessApi,
    );

    final ACHMandateBloc achMandateBloc =
        ACHMandateBloc(mandatoryRepository: achMandateRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ACHMandateBloc>(
        create: (_) => achMandateBloc
          ..add(ACHMandateInitialEvent(
              installmentAmount: 17000,
              listContactNumber: getContactNumbers())),
        child: ACHMandateView(
          listContactNumber: getContactNumbers(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(ACHMandateView), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final proceedButton = find.text("Proceed").first;
    expect(proceedButton, findsOneWidget);

    achMandateBloc.emit(ACHMandateState(
        selectedAchValue: NACHConstants.kEMandate,
        selectedContactNumber: "9619803979"));

    await tester.pumpWidget(widget);
    await tester.tap(proceedButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 4000));

    expect(find.byType(PennyDropDialogWidget), findsOneWidget);
  });

  testWidgets("ACH Mandate Screen Dialog with Ok button",
          (WidgetTester tester) async {
        MockAchMandateSuccessApi mockAchMandateSuccessApi =
        MockAchMandateSuccessApi();

        achMandateRepositoryImpl = AchMandateRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          achMandateApi: mockAchMandateSuccessApi,
        );

        final ACHMandateBloc achMandateBloc =
        ACHMandateBloc(mandatoryRepository: achMandateRepositoryImpl);

        mockNavigatorObserver = MockNavigatorObserver();

        final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<ACHMandateBloc>(
            create: (_) => achMandateBloc
              ..add(ACHMandateInitialEvent(
                  installmentAmount: 17000,
                  listContactNumber: getContactNumbers())),
            child: ACHMandateView(
              listContactNumber: getContactNumbers(),
            ),
          ),
        );
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
        expect(find.byType(ACHMandateView), findsWidgets);
        await tester.pumpAndSettle(const Duration(milliseconds: 400));

        final proceedButton = find.text("Proceed").first;
        expect(proceedButton, findsOneWidget);

        achMandateBloc.emit(ACHMandateState(
            selectedAchValue: NACHConstants.kEMandate,
            selectedContactNumber: "9619803979"));

        await tester.pumpWidget(widget);
        await tester.tap(proceedButton);
        await tester.pumpAndSettle(const Duration(milliseconds: 4000));

        expect(find.byType(PennyDropDialogWidget), findsOneWidget);

        final okButton = find.text("Ok").first;
        expect(okButton, findsOneWidget);
        await tester.tap(okButton);
        await tester.pumpAndSettle(const Duration(milliseconds: 4000));
      });

  testWidgets("ACH Mandate Screen Dialog with Close button",
          (WidgetTester tester) async {
        MockAchMandateSuccessApi mockAchMandateSuccessApi =
        MockAchMandateSuccessApi();

        achMandateRepositoryImpl = AchMandateRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          achMandateApi: mockAchMandateSuccessApi,
        );

        final ACHMandateBloc achMandateBloc =
        ACHMandateBloc(mandatoryRepository: achMandateRepositoryImpl);

        mockNavigatorObserver = MockNavigatorObserver();

        final TestableWidgetWrapper widget = TestableWidgetWrapper(
          mockObserver: mockNavigatorObserver,
          childWidget: BlocProvider<ACHMandateBloc>(
            create: (_) => achMandateBloc
              ..add(ACHMandateInitialEvent(
                  installmentAmount: 17000,
                  listContactNumber: getContactNumbers())),
            child: ACHMandateView(
              listContactNumber: getContactNumbers(),
            ),
          ),
        );
        await tester.pumpWidget(widget);
        await tester.binding.setSurfaceSize(Size(1064, 768));
        await tester.pumpAndSettle(const Duration(milliseconds: 400));
        expect(find.byType(ACHMandateView), findsWidgets);
        await tester.pumpAndSettle(const Duration(milliseconds: 400));

        final proceedButton = find.text("Proceed").first;
        expect(proceedButton, findsOneWidget);

        achMandateBloc.emit(ACHMandateState(
            selectedAchValue: NACHConstants.kEMandate,
            selectedContactNumber: "9619803979"));

        await tester.pumpWidget(widget);
        await tester.tap(proceedButton);
        await tester.pumpAndSettle(const Duration(milliseconds: 4000));

        expect(find.byType(PennyDropDialogWidget), findsOneWidget);

        final closeIcon = find.byIcon(Icons.close).first;
        expect(closeIcon, findsOneWidget);
        await tester.tap(closeIcon);
        await tester.pumpAndSettle(const Duration(milliseconds: 4000));
      });

  testWidgets("ACH Mandate Screen Proceed Button with UPI",
      (WidgetTester tester) async {
    MockAchMandateSuccessApi mockAchMandateSuccessApi =
        MockAchMandateSuccessApi();

    achMandateRepositoryImpl = AchMandateRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      achMandateApi: mockAchMandateSuccessApi,
    );

    final ACHMandateBloc achMandateBloc =
        ACHMandateBloc(mandatoryRepository: achMandateRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ACHMandateBloc>(
        create: (_) => achMandateBloc
          ..add(ACHMandateInitialEvent(
              installmentAmount: 17000,
              listContactNumber: getContactNumbers())),
        child: ACHMandateView(
          listContactNumber: getContactNumbers(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(ACHMandateView), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final proceedButton = find.text("Proceed").first;
    expect(proceedButton, findsOneWidget);

    achMandateBloc.emit(ACHMandateState(
        selectedAchValue: NACHConstants.kUpi,
        selectedContactNumber: "9619803979"));

    await tester.pumpWidget(widget);
    await tester.tap(proceedButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 4000));
  });

  testWidgets("ACH Mandate Screen Proceed Button with ScanNach",
      (WidgetTester tester) async {
    MockAchMandateSuccessApi mockAchMandateSuccessApi =
        MockAchMandateSuccessApi();

    achMandateRepositoryImpl = AchMandateRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      achMandateApi: mockAchMandateSuccessApi,
    );

    final ACHMandateBloc achMandateBloc =
        ACHMandateBloc(mandatoryRepository: achMandateRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ACHMandateBloc>(
        create: (_) => achMandateBloc
          ..add(ACHMandateInitialEvent(
              installmentAmount: 17000,
              listContactNumber: getContactNumbers())),
        child: ACHMandateView(
          listContactNumber: getContactNumbers(),
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(ACHMandateView), findsWidgets);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final proceedButton = find.text("Proceed").first;
    expect(proceedButton, findsOneWidget);

    achMandateBloc
        .emit(ACHMandateState(selectedAchValue: NACHConstants.kScanNach));

    await tester.pumpWidget(widget);
    await tester.tap(proceedButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 4000));
  });

  testWidgets("ACH Mandate Screen with Failure", (WidgetTester tester) async {
    MockAchMandateFailureApi mockAchMandateFailureApi =
    MockAchMandateFailureApi();

    achMandateRepositoryImpl = AchMandateRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      achMandateApi: mockAchMandateFailureApi,
    );

    final ACHMandateBloc achMandateBloc =
    ACHMandateBloc(mandatoryRepository: achMandateRepositoryImpl);

    mockNavigatorObserver = MockNavigatorObserver();

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<ACHMandateBloc>(
        create: (_) => achMandateBloc
          ..add(ACHMandateInitialEvent(
              installmentAmount: 17000,
              listContactNumber: getContactNumbers())),
        child: ACHMandateView(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

    final proceedButton = find.text("Proceed").first;
    expect(proceedButton, findsOneWidget);

    achMandateBloc.emit(ACHMandateState(
        selectedAchValue: NACHConstants.kEMandate,
        selectedContactNumber: "9619803979"));

    await tester.pumpWidget(widget);
    await tester.tap(proceedButton);
    await tester.pumpAndSettle(const Duration(milliseconds: 4000));

    expect(find.text("Technical error occurred"), findsWidgets);
  });
}
