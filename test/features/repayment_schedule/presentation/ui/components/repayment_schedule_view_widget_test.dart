import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/repayment_schedule_details_widget.dart";
import "package:fos_collection/features/accounts/repayment_schedule/data/model/repayment_schedule_request_model.dart";
import "package:fos_collection/features/accounts/repayment_schedule/data/repository_impl/repayment_schedule_repository_impl.dart";
import "package:fos_collection/features/accounts/repayment_schedule/presentation/bloc/repayment_schedule_bloc.dart";
import "package:fos_collection/features/accounts/repayment_schedule/presentation/ui/repayment_schedule_view.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";
import "package:visibility_detector/visibility_detector.dart";

import "../../../../common/testable_widget_wrapper.dart";
import "../../../mock_data/mock_repayment_schedule_remote_data_source.dart"
    as repayment_schedule;

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {
  @override
  Future<bool> isInternetAvailable() async {
    return true;
  }
}

void main() {
  late RepaymentScheduleRepositoryImpl repaymentScheduleRepositoryImpl;
  late repayment_schedule.MockRepaymentScheduleApi mockRepaymentScheduleApi;
  late repayment_schedule.MockRepaymentScheduleFailureApi
      mockRepaymentScheduleFailureApi;

  setUpAll(
    () async {
      TestWidgetsFlutterBinding.ensureInitialized();
      WidgetsFlutterBinding.ensureInitialized();

      VisibilityDetectorController.instance.updateInterval = Duration.zero;

      mockRepaymentScheduleApi = repayment_schedule.MockRepaymentScheduleApi();
      mockRepaymentScheduleFailureApi =
          repayment_schedule.MockRepaymentScheduleFailureApi();

      repaymentScheduleRepositoryImpl = RepaymentScheduleRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          repaymentScheduleApi: mockRepaymentScheduleApi);
    },
  );

  testWidgets("Repayment Schedule Screen - Something went wrong",
      (WidgetTester tester) async {
    var repaymentScheduleRepositoryImpl = RepaymentScheduleRepositoryImpl(
        networkInfo: MockNetworkConnectivityInfo(),
        repaymentScheduleApi: mockRepaymentScheduleFailureApi);
    RepaymentScheduleBloc repaymentScheduleBloc = RepaymentScheduleBloc(
      repaymentScheduleRepo: repaymentScheduleRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<RepaymentScheduleBloc>(
            create: (_) => repaymentScheduleBloc
              ..add(
                GetRepaymentScheduleEvent(
                  repaymentScheduleRequestModel:
                      RepaymentScheduleRequestModel(hpaNumber: "1234"),
                ),
              ),
          ),
        ],
        child: RepaymentScheduleView(
          hpaNumber: "1234",
        ),
      ),
    );

    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pumpAndSettle();
    expect(find.text("Something went wrong !..."), findsOneWidget);
  });

  testWidgets("Repayment Schedule Screen - Initial Setup",
      (WidgetTester tester) async {
    RepaymentScheduleBloc repaymentScheduleBloc = RepaymentScheduleBloc(
      repaymentScheduleRepo: repaymentScheduleRepositoryImpl,
    );

    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: MultiBlocProvider(
        providers: [
          BlocProvider<RepaymentScheduleBloc>(
            create: (_) => repaymentScheduleBloc
              ..add(
                GetRepaymentScheduleEvent(
                  repaymentScheduleRequestModel:
                      RepaymentScheduleRequestModel(hpaNumber: "1234"),
                ),
              ),
          ),
        ],
        child: RepaymentScheduleView(
          tenure: 1,
          hpaNumber: "1234",
          amountFinanced: 1,
          rate: 2,
          instalmentType: "",
        ),
      ),
    );
    await tester.pumpWidget(widget);
    await tester.binding.setSurfaceSize(Size(1064, 768));
    await tester.pump();
    expect(find.byType(RepaymentScheduleDetailsWidget, skipOffstage: false),
        findsOneWidget);
  });
}
