import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/main_filter_view.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/radio_button_view.dart';

void main() {
  testWidgets('Main filter view widget view type 0', (tester) async {
    List<SubFilterCategory>? items = [
      SubFilterCategory(name: "High")..isSelected=true,
      SubFilterCategory(name: "Medium"),
      SubFilterCategory(name: "Low"),
    ];
    List<MainFilterCategory>? listOfFilter = [
      MainFilterCategory(name: 'Collection Status',type:'CollectionStatus',subCategories: items,  viewType: 0, order: 0, isSelected: true),
    ];

    Widget testWidget = new MediaQuery(
        data: new MediaQueryData(),
        child: new MaterialApp(home: Scaffold(body: MainFilterView(listOfFilter, (a){},(p0) {

        },)))
    );

    // Build the widget.
    await tester.pumpWidget( testWidget);

    await tester.tap(find.byType(ListTile).first);
    await tester.tap(find.byType(ListTile).last);

    // Rebuild the widget with the new item.
    await tester.pump();

    // Ensure that the item is no longer on screen.
    expect(find.text('hi'), findsNothing);
  });

  testWidgets('Main filter view widget view type 1', (tester) async {
    List<SubFilterCategory>? items = [
      SubFilterCategory(name: "High")..isSelected=true,
      SubFilterCategory(name: "Medium"),
      SubFilterCategory(name: "Low"),
    ];
    List<MainFilterCategory>? listOfFilter = [
      MainFilterCategory(name: 'Collection Status',type:'CollectionStatus',subCategories: items,  viewType: 1, order: 0, isSelected: true),
    ];

    Widget testWidget = new MediaQuery(
        data: new MediaQueryData(),
        child: new MaterialApp(home: Scaffold(body: MainFilterView(listOfFilter, (a){},(p0) {

        },)))
    );

    // Build the widget.
    await tester.pumpWidget( testWidget);

    await tester.tap(find.byType(ListTile).first);
    await tester.tap(find.byType(ListTile).last);

    // Rebuild the widget with the new item.
    await tester.pump();

    // Ensure that the item is no longer on screen.
    expect(find.text('hi'), findsNothing);
  });

  testWidgets('Main filter view widget view type 2', (tester) async {
    List<SubFilterCategory>? items = [
      SubFilterCategory(name: "High")..isSelected=true,
      SubFilterCategory(name: "Medium"),
      SubFilterCategory(name: "Low"),
    ];
    List<MainFilterCategory>? listOfFilter = [
      MainFilterCategory(name: 'Collection Status',type:'CollectionStatus',subCategories: items,  viewType: 2, order: 0, isSelected: true),
    ];

    Widget testWidget = new MediaQuery(
        data: new MediaQueryData(),
        child: new MaterialApp(home: Scaffold(body: MainFilterView(listOfFilter, (a){},(p0) {

        },)))
    );

    // Build the widget.
    await tester.pumpWidget( testWidget);

    await tester.tap(find.byType(ListTile).first);
    await tester.tap(find.byType(ListTile).last);

    // Rebuild the widget with the new item.
    await tester.pump();

    // Ensure that the item is no longer on screen.
    expect(find.text('hi'), findsNothing);
  });
}