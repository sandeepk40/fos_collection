import "package:dls/theme/app_theme.dart";
import "package:flutter/src/widgets/basic.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/entity/contact_number_entity.dart";
import "package:fos_collection/features/common/account/domain/repositories/call_status_repository.dart";
import "package:fos_collection/features/common/account/domain/repositories/online_call_repository.dart";
import "package:fos_collection/features/common/cloud_telephony/widget/call_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";
import "package:mocktail/mocktail.dart";
import "package:network/utils/connectivity_info.dart";

class MockOnlineCallRepository extends Mock implements OnlineCallRepository {}

class MockNetworkConnectivityInfo extends Mock
    implements NetworkConnectivityInfo {}

class MockCallStatusRepository extends Mock implements CallStatusRepository {}

void main() async {
  late GoldenBuilder builder;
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
                contactNumberEntity: [
                  ContactNumberEntity(phoneNumber: "1234567890")
                ],
                onTap: () {},
                isCircleCallButton: false,
              ),
            ));
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "call_widget_golden_test");
    },
  );
}
