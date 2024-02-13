import "package:dls/theme/app_theme.dart";
import "package:flutter/src/widgets/basic.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/common/account/data/repository_imp/call_status_repository_impl.dart";
import "package:fos_collection/features/common/account/data/repository_imp/online_call_repository_impl.dart";
import "package:fos_collection/features/common/account/domain/repositories/call_status_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/online_call_repository.dart";
import "package:fos_collection/features/common/cloud_telephony/bloc/cloud_telephony_bloc.dart";
import "package:fos_collection/features/common/cloud_telephony/widget/call_widget.dart";
import "package:get_it/get_it.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

import "../../../allocated_accounts/mock_data/mock_allocated_accounts_remote_data_source.dart";

class MockOnlineCallRepository extends Mock implements OnlineCallRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockCallStatusRepository extends Mock implements CallStatusRepository {}

void main() async {
  var builder;
  final CloudTelephonyBloc cloudTelephonyBloc = CloudTelephonyBloc(
      onlineCallRepo: OnlineCallRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          onlineCallApi: MockOnlineCallApi()),
      callStatusRepository: CallStatusRepositoryImpl(
          networkInfo: MockNetworkConnectivityInfo(),
          callStatusInfoApi: MockCallStatusCompletedApi()));
  await GetIt.instance.reset();
  GetIt.instance.registerFactory<CloudTelephonyBloc>(() => cloudTelephonyBloc);
  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Call Widget",
    (tester) async {
      builder
        ..addScenario(
            "",
            SizedBox(
              height: 100,
              width: 100,
              child: CallWidget(
                hpaNumber: "",
                contactNumberEntity: [],
                isCircleCallButton: false,
              ),
            )

            /* BlocProvider(
            create: (context) => CloudTelephonyBloc(
                onlineCallRepo: MockOnlineCallRepository(),
                callStatusRepository: MockCallStatusRepository()),
            child: SizedBox(
              height: 100,
              width: 100,
              child: CallButtonWidget(
                contactNumberEntity: [],
                hpaNumber: "",
                isCircleCallButton: false,
              ),
            ),
          ),*/
            );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "call_widget_golden_test");
    },
  );
}
