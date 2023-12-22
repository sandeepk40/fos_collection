import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/utils/file_handler.dart";
import "package:fos_collection/features/account_details/data/datasource/remote/account_details_api.dart";
import "package:fos_collection/features/allocated_accountsync/data/datasource/outbound_sync_event_db_source_impl.dart";
import "package:fos_collection/features/payment/data/datasource/remote/collect_payment_api.dart";
import "package:fos_collection/features/payment/data/repository_impl/payment_repository_impl.dart";
import "package:fos_collection/features/payment/presentation/bloc/collect_payment_bloc.dart";
import "package:fos_collection/features/payment/presentation/ui/collect_payment_screen.dart";
import "package:fos_collection/features/record_ptp/data/datasource/remote/record_ptp_api.dart";
import "package:fos_collection/features/record_ptp/data/repository_impl/record_ptp_repository_impl.dart";
import "package:fos_collection/features/record_ptp/domain/entities/record_ptp_entity.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "../../../../common/testable_widget_wrapper.dart";
import "package:flutter_bloc/flutter_bloc.dart";

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isConnected() async {
    return true;
  }
}

class MockRecordPtpApi extends Mock implements RecordPtpApi {}

class MockCollectPaymentApi extends Mock implements CollectPaymentApi {}

class MockAccountDetailsApi extends Mock implements AccountDetailsApi {}

void main() {
  late PaymentRepositoryImpl paymentRepositoryImpl;
  late RecordPtpMomRepositoryImpl recordPtpRepositoryImpl;
  late RecordPtpEntity recordPtpEntity;
  late MockRecordPtpApi mockRecordPtpApi;
  late MockCollectPaymentApi mockCollectPaymentApi;

  late MockAccountDetailsApi mockAccountDetailsApi;
  late OutboundSyncEventDBSource dataSource;
  late FileHandler fileHandler;

  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    WidgetsFlutterBinding.ensureInitialized();
    mockCollectPaymentApi = MockCollectPaymentApi();
    mockRecordPtpApi = MockRecordPtpApi();
    paymentRepositoryImpl = PaymentRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),
      paymentApi: mockCollectPaymentApi,
      recordPtpApi: mockRecordPtpApi,
    );
    recordPtpRepositoryImpl = RecordPtpMomRepositoryImpl(
      networkInfo: MockNetworkConnectivityInfo(),

    );
    recordPtpEntity = RecordPtpEntity();
  });

  testWidgets("Collect Payment Screen", (WidgetTester tester) async {
    final CollectPaymentBloc collectPaymentBloc = CollectPaymentBloc(
        recordPtpEntity,
        paymentRepository: paymentRepositoryImpl,
        recordPtpMomRepository: recordPtpRepositoryImpl);
    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: BlocProvider<CollectPaymentBloc>(
        create: (_) => collectPaymentBloc,
        child: CollectPaymentScreen(),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle(const Duration(milliseconds: 400));

  });
}
