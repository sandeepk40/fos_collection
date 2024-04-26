import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import "package:fos_collection/features/widgets/offline_widget.dart";
import "package:storage/storage_manager.dart";

import "../common/testable_widget_wrapper.dart";


void main() {


  Widget buildAddressWidget({String? contactAddressText}) {
    return OfflineWidget(
        subTitle: "Test off line",
        localStorage: Storage.secureManager);
  }

  testWidgets('Test off line test', (tester) async {


    final TestableWidgetWrapper widget = TestableWidgetWrapper(
      childWidget: buildAddressWidget(),
    );
    await tester.pumpWidget(widget);

    final myWidget = find.byType(OfflineWidget);
    expect(myWidget, findsOneWidget);

    // final button = find.widgetWithText(RaisedButton, "Button text");
    // expect(button, findsOneWidget);
  });
}