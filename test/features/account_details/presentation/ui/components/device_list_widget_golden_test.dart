import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_blue_plus/flutter_blue_plus.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/DeviceListWidget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)},
  );
//TODO Mahesh to fix this
  // testGoldens(
  //   "Device List Widget",
  //   (tester) async {
  //     builder
  //       ..addScenario(
  //         "show bottom sheet",
  //         Expanded(
  //           child: DeviceListWidget(
  //               deviceList: [BluetoothDevice(remoteId: DeviceIdentifier(""),
  //               )],
  //           onDeviceSelected: (a,b,c){}),
  //         ),
  //       );
  //     await tester.pumpWidgetBuilder(builder.build(),
  //         wrapper: materialAppWrapper(
  //           theme: AppTheme.lightTheme,
  //         ));
  //     await screenMatchesGolden(tester, "device_list_widget_golden_test");
  //   },
  // );
}
