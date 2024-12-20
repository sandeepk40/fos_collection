import "package:dls/assets/f_o_s_icons_icons.dart";
import "package:dls/widgets/cards/deferred_card/kebab_menu_button.dart";
import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/disposition/disposition_widget_keys.dart";
import "package:fos_collection/features/disposition/history_details/data/repository_impl/attachment_download_repository_impl.dart";
import "package:fos_collection/features/disposition/history_details/data/repository_impl/disposition_history_details_repository_impl.dart";
import "package:fos_collection/features/disposition/history_details/domain/repositories/attachment_download_repository.dart";
import "package:fos_collection/features/disposition/history_details/presentation/bloc/disposition_history_details_bloc.dart";
import "package:fos_collection/features/disposition/history_details/presentation/ui/components/attachment_widget.dart";
import "package:fos_collection/features/disposition/history_details/presentation/ui/disposition_history_details_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_disposition_history_details_data_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late MockPtpMomHistoryDetailsActions mockPtpMomHistoryDetailsActions;
  late MockNavigatorObserver mockNavigatorObserver;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    mockPtpMomHistoryDetailsActions = MockPtpMomHistoryDetailsActions();
    mockNavigatorObserver = MockNavigatorObserver();
  });

  testWidgets("Ptp Mom History Details Intial State",
      (WidgetTester tester) async {
    final DispositionHistoryDetailsRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            dispositionHistoryDetailsApi: MockPtpMomHistoryDetailsApi());

    final AttachmentDownloadRepository attachmentDownloadRepository =
        AttachmentDownloadRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            attachmentDownloadApi: MockAttachmentDownloadApi());

    final DispositionHistoryDetailsBloc accountsBloc =
        DispositionHistoryDetailsBloc(
            attachmentDownloadRepository: attachmentDownloadRepository,
            ptpMomHistoryDetails: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryDetailsBloc>(
        create: (_) => accountsBloc,
        child: DispositionHistoryDetailsScreen(
            dispositionHistoryDetailsActions: mockPtpMomHistoryDetailsActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryDetailsWidgetKeys.scaffold),
        findsOneWidget);
    final backButton = find.byIcon(FOSIcons.back_icon);
    expect(backButton, findsOneWidget);
    await tester.tap(backButton);
    await tester.pumpAndSettle();
  });
  testWidgets("Ptp Mom History Details Intial State - kebab",
      (WidgetTester tester) async {
    final DispositionHistoryDetailsRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            dispositionHistoryDetailsApi: MockPtpMomHistoryDetailsApi());
    final AttachmentDownloadRepository attachmentDownloadRepository =
        AttachmentDownloadRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            attachmentDownloadApi: MockAttachmentDownloadApi());
    final DispositionHistoryDetailsBloc accountsBloc =
        DispositionHistoryDetailsBloc(
            attachmentDownloadRepository: attachmentDownloadRepository,
            ptpMomHistoryDetails: ptpMomHistoryRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DispositionHistoryDetailsBloc>(
        create: (_) => accountsBloc,
        child: DispositionHistoryDetailsScreen(
            dispositionHistoryDetailsActions: mockPtpMomHistoryDetailsActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    // Check kebab menu button widget is available
    final kebabMenu = find.byType(kebabMenuButton);
    expect(kebabMenu, findsOneWidget);
    // Click on kebabMenu
    await tester.tap(kebabMenu);
    await tester.pumpAndSettle();
    // Click on Helpdesk
    await tester.tap(find.text("Helpdesk"));
    await tester.pumpAndSettle();
    verify(() => mockNavigatorObserver.didPush(raiseATicketScreen, any()));
    expect(find.byType(Container), findsOneWidget);
  });

  testWidgets("Ptp Mom History Details Api Call", (WidgetTester tester) async {
    final DispositionHistoryDetailsRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            dispositionHistoryDetailsApi: MockPtpMomHistoryDetailsApi());

    final AttachmentDownloadRepository attachmentDownloadRepository =
        AttachmentDownloadRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            attachmentDownloadApi: MockAttachmentDownloadApi());

    final DispositionHistoryDetailsBloc accountsBloc =
        DispositionHistoryDetailsBloc(
            attachmentDownloadRepository: attachmentDownloadRepository,
            ptpMomHistoryDetails: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryDetailsBloc>(
        create: (_) => accountsBloc
          ..add(IntialDataHistoryDetailsEvent(
              hpaNumber: "5382242", refrenceNumber: "123456")),
        child: DispositionHistoryDetailsScreen(
            dispositionHistoryDetailsActions: mockPtpMomHistoryDetailsActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryDetailsWidgetKeys.scaffold),
        findsOneWidget);

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryDetailsWidgetKeys.ptpfields),
        findsOneWidget);
  });

  testWidgets("Ptp Mom History Details Api Call: Internet Not connected",
      (WidgetTester tester) async {
    final DispositionHistoryDetailsRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoNotConnected(),
            dispositionHistoryDetailsApi: MockPtpMomHistoryDetailsApi());

    final AttachmentDownloadRepository attachmentDownloadRepository =
        AttachmentDownloadRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            attachmentDownloadApi: MockAttachmentDownloadApi());

    final DispositionHistoryDetailsBloc accountsBloc =
        DispositionHistoryDetailsBloc(
            attachmentDownloadRepository: attachmentDownloadRepository,
            ptpMomHistoryDetails: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryDetailsBloc>(
        create: (_) => accountsBloc
          ..add(IntialDataHistoryDetailsEvent(hpaNumber: "5382242")),
        child: DispositionHistoryDetailsScreen(
            dispositionHistoryDetailsActions: mockPtpMomHistoryDetailsActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryDetailsWidgetKeys.scaffold),
        findsOneWidget);

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryDetailsWidgetKeys.snackbar),
        findsOneWidget);
  });

  testWidgets("Ptp Mom History Details Api Call: Failure",
      (WidgetTester tester) async {
    final DispositionHistoryDetailsRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            dispositionHistoryDetailsApi: MockPtpMomHistoryApiFailure());

    final AttachmentDownloadRepository attachmentDownloadRepository =
        AttachmentDownloadRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            attachmentDownloadApi: MockAttachmentDownloadApi());

    final DispositionHistoryDetailsBloc accountsBloc =
        DispositionHistoryDetailsBloc(
            attachmentDownloadRepository: attachmentDownloadRepository,
            ptpMomHistoryDetails: ptpMomHistoryRepositoryImpl);

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryDetailsBloc>(
        create: (_) => accountsBloc
          ..add(IntialDataHistoryDetailsEvent(hpaNumber: "5382242")),
        child: DispositionHistoryDetailsScreen(
            dispositionHistoryDetailsActions: mockPtpMomHistoryDetailsActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryDetailsWidgetKeys.scaffold),
        findsOneWidget);

    // await tester.pumpWidget(widget);
    // await tester.binding.setSurfaceSize(Size(1064, 768));
    // await tester.pumpAndSettle(const Duration(milliseconds: 400));
    // expect(
    //     find.byKey(PtpMomHistoryDetailsWidgetKeys.noDataFound), findsOneWidget);
  });

  testWidgets("On Attachment API Success", (WidgetTester tester) async {
    final DispositionHistoryDetailsRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            dispositionHistoryDetailsApi: MockPtpMomHistoryDetailsApi());
    final AttachmentDownloadRepository attachmentDownloadRepository =
        AttachmentDownloadRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            attachmentDownloadApi: MockAttachmentDownloadApi());
    final DispositionHistoryDetailsBloc accountsBloc =
        DispositionHistoryDetailsBloc(
            attachmentDownloadRepository: attachmentDownloadRepository,
            ptpMomHistoryDetails: ptpMomHistoryRepositoryImpl);
    mockNavigatorObserver = MockNavigatorObserver();
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      mockObserver: mockNavigatorObserver,
      childWidget: BlocProvider<DispositionHistoryDetailsBloc>(
        create: (_) => accountsBloc
          ..add(IntialDataHistoryDetailsEvent(
              hpaNumber: "5382242", refrenceNumber: "123456")),
        child: DispositionHistoryDetailsScreen(
            dispositionHistoryDetailsActions: mockPtpMomHistoryDetailsActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryDetailsWidgetKeys.scaffold),
        findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(AttachmentWidget), findsWidgets);
    final attachmentWidgetWidget = find.byType(AttachmentWidget).first;
    await tester.dragUntilVisible(
        attachmentWidgetWidget,
        find.byType(SingleChildScrollView), // widget you want to scroll
        const Offset(0, 50));
    await tester.tap(attachmentWidgetWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    verify(() => mockNavigatorObserver.didPush(onTapAttachment, any()));
    expect(find.byType(Container), findsWidgets);
  });

  testWidgets("On Attachment API Failure", (WidgetTester tester) async {
    final DispositionHistoryDetailsRepositoryImpl ptpMomHistoryRepositoryImpl =
        DispositionHistoryDetailsRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            dispositionHistoryDetailsApi: MockPtpMomHistoryDetailsApi());
    final AttachmentDownloadRepository attachmentDownloadRepository =
        AttachmentDownloadRepositoryImpl(
            networkInfo: MockNetworkConnectivityInfoConnected(),
            attachmentDownloadApi: MockAttachmentDownloadFailureApi());
    final DispositionHistoryDetailsBloc accountsBloc =
        DispositionHistoryDetailsBloc(
            attachmentDownloadRepository: attachmentDownloadRepository,
            ptpMomHistoryDetails: ptpMomHistoryRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<DispositionHistoryDetailsBloc>(
        create: (_) => accountsBloc
          ..add(IntialDataHistoryDetailsEvent(
              hpaNumber: "5382242", refrenceNumber: "123456")),
        child: DispositionHistoryDetailsScreen(
            dispositionHistoryDetailsActions: mockPtpMomHistoryDetailsActions),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryDetailsWidgetKeys.scaffold),
        findsOneWidget);
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byType(AttachmentWidget), findsWidgets);
    final attachmentWidgetWidget = find.byType(AttachmentWidget).first;
    await tester.dragUntilVisible(
        attachmentWidgetWidget,
        find.byType(SingleChildScrollView), // widget you want to scroll
        const Offset(0, 50));
    await tester.tap(attachmentWidgetWidget);
    await tester.pumpAndSettle(const Duration(milliseconds: 400));
    expect(find.byKey(DispositionHistoryDetailsWidgetKeys.snackbar),
        findsOneWidget);
  });
}
