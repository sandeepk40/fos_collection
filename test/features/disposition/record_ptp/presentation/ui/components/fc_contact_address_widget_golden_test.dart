// import "package:flutter_test/flutter_test.dart";
// import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  // late GoldenBuilder builder;
  //
  // setUp(
  //   () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  // );

  //TODO: We need to fix
  /*
  testWidgets("Tap on Address", (tester) async {
    List<AddressEntity> listAddress = [];
    AddressEntity recordPtpMomAddressEntity = AddressEntity();
    listAddress.add(recordPtpMomAddressEntity);

    Widget testWidget = MediaQuery(
        data: MediaQueryData(),
        child: MaterialApp(
            home: Scaffold(
                body: SizedBox(
          width: 300.0,
          height: 500.0,
          child: FcContactAddressWidget(
            listAddressEntity: listAddress,
            onTapAddressItem: (entity) {},
          ),
        ))));

    // Build the widget.
    await tester.pumpWidget(testWidget);
    await tester.tap(find.byType(FcAddressDetailsWidget).last);
    await tester.tap(find.byType(GestureDetector).last);
    // Rebuild the widget with the new item.
    await tester.pump();
    // Ensure that the item is no longer on screen.
    expect(find.text("hi"), findsNothing);
  });

  Widget buildAddressListWidget() {
    return SizedBox(
      width: 300.0,
      height: 500.0,
      child: FcContactAddressWidget(
        listAddressEntity: getAddressList(),
      ),
    );
  }

  testGoldens(
    "Contact Details Widget Test",
    (tester) async {
      builder
        ..addScenario(
          "Address List Widget",
          buildAddressListWidget(),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      // await Future.delayed(const Duration(seconds: 1));
      await screenMatchesGolden(
          tester, "fc_contact_address_widget_golden_test");
    },
  );*/
}
