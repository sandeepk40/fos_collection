import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/components/filter/domain/category_entity.dart";
import "package:fos_collection/core/components/filter/presentation/widgets/radio_button_widget.dart";

void main() {
  testWidgets("Add and remove a todo", (tester) async {
    List<SubCategoryEntity>? items = [
      SubCategoryEntity(name: "High")..isApplied = true,
      SubCategoryEntity(name: "Medium"),
      SubCategoryEntity(name: "Low"),
    ];

    Widget testWidget = MediaQuery(
        data: MediaQueryData(),
        child: MaterialApp(
            home: Scaffold(
                body: RadioButtonView(
                    subFilterCategory: items,
                    onSubCategorySelected: (value) {}))));

    // Build the widget.
    await tester.pumpWidget(testWidget);

    await tester.tap(find.byType(ListTile).last);

    // Rebuild the widget with the new item.
    await tester.pump();

    // Ensure that the item is no longer on screen.
    expect(find.text("hi"), findsNothing);
  });
}
