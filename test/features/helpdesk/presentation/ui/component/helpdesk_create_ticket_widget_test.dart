import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
void main() {
  testWidgets('MyFormWidget Test', (WidgetTester tester) async {
    // Build our widget and trigger a frame.
    await tester.pumpWidget(MaterialApp(home: MyFormWidget()));
    // Finder for the first dropdown button
    final dropdown1Finder = find.byKey(Key('dropdown1'));
    expect(dropdown1Finder, findsOneWidget);
    // Tap the first dropdown to open the menu
    await tester.tap(dropdown1Finder);
    await tester.pumpAndSettle();
    // Finder for an item in the dropdown menu (replace with actual value)
    final dropdown1ItemFinder = find.text('Item 1');
    expect(dropdown1ItemFinder, findsOneWidget);
    // Tap the desired item in the dropdown menu
    await tester.tap(dropdown1ItemFinder);
    await tester.pumpAndSettle();
    // Repeat the same process for the second dropdown, editable text field, and submit button
    // Finder for the second dropdown button
    final dropdown2Finder = find.byKey(Key('dropdown2'));
    expect(dropdown2Finder, findsOneWidget);
    // Tap the second dropdown to open the menu
    await tester.tap(dropdown2Finder);
    await tester.pumpAndSettle();
    // Finder for an item in the second dropdown menu (replace with actual value)
    final dropdown2ItemFinder = find.text('Item 2');
    expect(dropdown2ItemFinder, findsOneWidget);
    // Tap the desired item in the second dropdown menu
    await tester.tap(dropdown2ItemFinder);
    await tester.pumpAndSettle();
    // Finder for the editable text field
    final textFieldFinder = find.byKey(Key('editableTextField'));
    expect(textFieldFinder, findsOneWidget);
    // Enter text into the editable text field
    await tester.enterText(textFieldFinder, 'Test Text');
    await tester.pumpAndSettle();
    // Finder for the submit button
    final submitButtonFinder = find.byKey(Key('submitButton'));
    expect(submitButtonFinder, findsOneWidget);
    // Tap the submit button
    await tester.tap(submitButtonFinder);
    await tester.pumpAndSettle();
    // Add any additional assertions based on the expected behavior after submitting
  });
}