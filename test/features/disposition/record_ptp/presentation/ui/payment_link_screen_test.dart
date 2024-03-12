import "package:dls/widgets/appbar/appbar_widget_fullscreen.dart";
import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/text_field/outlined_text_field_widget_v2.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/utils/file_handler/file_handler.dart";
import "package:fos_collection/core/utils/file_handler/file_system.dart";
import "package:fos_collection/features/common/components/contact_number_list_widget.dart";
import "package:fos_collection/features/common/components/contact_numbers_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/data/repository_impl/record_ptp_repository_manager_impl.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/payment_link_bloc.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/bloc/payment_link_event.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/components/fc_contact_details_widget.dart";
import "package:fos_collection/features/disposition/record_ptp/presentation/ui/payment_link_screen.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "../../../../payment/mock_data/mock_collect_payment_remote_data_source.dart";

void main() {
  late FileHandler fileHandler;
  late MockOutboundSyncEventDBSourceImpl mockDBSource;
  late MockCloudUploadRepository mockCloudUploadRepository;
  late MockIsolateOutboundSyncManager mockIsolateOutboundSyncManager;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    mockDBSource = MockOutboundSyncEventDBSourceImpl();
    fileHandler = MockFileHandler(fileSystem: FileSystem());
    mockCloudUploadRepository = MockCloudUploadRepository();
    mockIsolateOutboundSyncManager = MockIsolateOutboundSyncManager();
  });

  testWidgets("Collect Payment Screen Intial State",
      (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    PaymentLinkBloc paymentLinkBloc = PaymentLinkBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        systemStatusManager: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PaymentLinkBloc>(
        create: (_) => paymentLinkBloc
          ..add(InitialPaymentLinkEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: "Cash", accountType: "AUTOFIN"))),
        child: PaymentLinkScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(AppBarFullScreenWidget), findsOneWidget);
  });
  testWidgets("Collect Payment on info tap State", (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    PaymentLinkBloc paymentLinkBloc = PaymentLinkBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        systemStatusManager: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PaymentLinkBloc>(
        create: (_) => paymentLinkBloc
          ..add(InitialPaymentLinkEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: "Cash", accountType: "AUTOFIN"))),
        child: PaymentLinkScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    final textField =
        find.byType(OutlinedTextFieldWidgetV2, skipOffstage: false);
    expect(textField, findsOneWidget);
    // Tap on Submit button
    await tester.tap(textField, warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(OverDueDetailWidget), findsOneWidget);
    await tester.tap(textField, warnIfMissed: false);
  });
  testWidgets("Collect Payment select contact number tap State", (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    PaymentLinkBloc paymentLinkBloc = PaymentLinkBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        systemStatusManager: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PaymentLinkBloc>(
        create: (_) => paymentLinkBloc
          ..add(InitialPaymentLinkEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: "Cash", accountType: "AUTOFIN"))),
        child: PaymentLinkScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    expect(find.byType(ContactNumbersWidget), findsOneWidget);
    await tester.tap(find.byType(ContactNumbersWidget, skipOffstage: false));
    await tester.pumpAndSettle();
    expect(find.byType(ContactNumberListWidget), findsOneWidget);
    await tester.tap(find.byType(FcContactDetailsWidget, skipOffstage: false));
  });
  testWidgets("Collect Payment submit button tap State", (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApi(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    PaymentLinkBloc paymentLinkBloc = PaymentLinkBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        systemStatusManager: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PaymentLinkBloc>(
        create: (_) => paymentLinkBloc
          ..add(InitialPaymentLinkEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: "Cash", accountType: "AUTOFIN"))),
        child: PaymentLinkScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    expect(find.byType(ContactNumbersWidget), findsOneWidget);
    await tester.tap(find.byType(ContactNumbersWidget, skipOffstage: false));
    await tester.pumpAndSettle();
    expect(find.byType(ContactNumberListWidget), findsOneWidget);
    await tester.tap(find.byType(FcContactDetailsWidget, skipOffstage: false));
    await tester.pumpAndSettle();

    final submitButton =
    find.byType(FilledButtonWidget, skipOffstage: false);
    expect(submitButton, findsOneWidget);
    // Tap on Submit button
    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });
  testWidgets("Collect Payment submit button failure tap State", (WidgetTester tester) async {
    final RecordPtpRepositoryManagerImpl recordPtpMomRepositoryImpl =
        RecordPtpRepositoryManagerImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      recordPtpMomApi: MockRecordPtpApiFailure(),
      dataSource: mockDBSource,
      fileHandler: fileHandler,
      uploadRepository: mockCloudUploadRepository,
      isolateOutboundSyncManager: mockIsolateOutboundSyncManager,
    );

    PaymentLinkBloc paymentLinkBloc = PaymentLinkBloc(
        recordPtpMomRepository: recordPtpMomRepositoryImpl,
        systemStatusManager: MockSystemStatusManager());

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<PaymentLinkBloc>(
        create: (_) => paymentLinkBloc
          ..add(InitialPaymentLinkEvent(
              recordPtpEntity:
                  getRecordPtpEntity(type: "Cash", accountType: "AUTOFIN"))),
        child: PaymentLinkScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();

    expect(find.byType(ContactNumbersWidget), findsOneWidget);
    await tester.tap(find.byType(ContactNumbersWidget, skipOffstage: false));
    await tester.pumpAndSettle();
    expect(find.byType(ContactNumberListWidget), findsOneWidget);
    await tester.tap(find.byType(FcContactDetailsWidget, skipOffstage: false));
    await tester.pumpAndSettle();

    final submitButton =
    find.byType(FilledButtonWidget, skipOffstage: false);
    expect(submitButton, findsOneWidget);
    // Tap on Submit button
    await tester.tap(submitButton, warnIfMissed: false);
    await tester.pumpAndSettle();
  });
}
