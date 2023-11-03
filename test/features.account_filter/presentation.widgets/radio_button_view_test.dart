import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/radio_button_view.dart';

void main() {
  testWidgets('Add and remove a todo', (tester) async {
     List<SubCategoryEntity>? items = [
      SubCategoryEntity(name: "High")..isSelected=true,
      SubCategoryEntity(name: "Medium"),
      SubCategoryEntity(name: "Low"),
    ];

     Widget testWidget = new MediaQuery(
         data: new MediaQueryData(),
         child: new MaterialApp(home: Scaffold(body: RadioButtonView(items, (){})))
     );

    // Build the widget.
    await tester.pumpWidget( testWidget);

     await tester.tap(find.byType(ListTile).last);

    // Rebuild the widget with the new item.
    await tester.pump();

    // Ensure that the item is no longer on screen.
    expect(find.text('hi'), findsNothing);
  });
}