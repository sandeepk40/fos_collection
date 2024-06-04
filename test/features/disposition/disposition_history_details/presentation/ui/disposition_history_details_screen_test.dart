import "package:flutter/cupertino.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/disposition/disposition_widget_keys.dart";
import "package:fos_collection/features/disposition/history_details/data/repository_impl/attachment_download_repository_impl.dart";
import "package:fos_collection/features/disposition/history_details/data/repository_impl/disposition_history_details_repository_impl.dart";
import "package:fos_collection/features/disposition/history_details/domain/repositories/attachment_download_repository.dart";
import "package:fos_collection/features/disposition/history_details/presentation/bloc/disposition_history_details_bloc.dart";
import "package:fos_collection/features/disposition/history_details/presentation/ui/disposition_history_details_screen.dart";
import "package:mocktail/mocktail.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../mock_data/mock_disposition_history_details_data_source.dart";

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late MockPtpMomHistoryDetailsActions mockPtpMomHistoryDetailsActions;

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    registerFallbackValue(FakeRoute());
    mockPtpMomHistoryDetailsActions = MockPtpMomHistoryDetailsActions();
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
}
