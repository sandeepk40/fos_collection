import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_filter/domain/entities/category_entity.dart";
import "package:fos_collection/features/accounts/account_filter/presentation/ui/widgets/radio_button_widget.dart";

void main() {
  testWidgets("Add and remove a todo", (tester) async {
     List<SubCategoryEntity>? items = [
      SubCategoryEntity(name: "High")..isApplied=true,
      SubCategoryEntity(name: "Medium"),
      SubCategoryEntity(name: "Low"),
    ];

     Widget testWidget = MediaQuery(
         data: MediaQueryData(),
         child: MaterialApp(home: Scaffold(body: RadioButtonView(items, (value){})))
     );

    // Build the widget.
    await tester.pumpWidget( testWidget);

     await tester.tap(find.byType(ListTile).last);

    // Rebuild the widget with the new item.
    await tester.pump();

    // Ensure that the item is no longer on screen.
    expect(find.text("hi"), findsNothing);
  });
}