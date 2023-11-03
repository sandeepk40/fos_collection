import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_filter/domain/entities/category_entity.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/screens/filter_screen.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/sub_filter_screen.dart';

void main() {
  testWidgets('Sub filter widget Checkbox', (tester) async {
     List<SubCategoryEntity>? items = [
      SubCategoryEntity(name: "High")..isSelected=true,
      SubCategoryEntity(name: "Medium"),
      SubCategoryEntity(name: "Low"),
    ];

     Widget testWidget = new MediaQuery(
         data: new MediaQueryData(),
         child: new MaterialApp(home: Scaffold(body: SubFilterWidget(SubFilterTypeEnum.checkBoxMultiSelectView, items,(a){})))
     );

    // Build the widget.
    await tester.pumpWidget( testWidget);

     await tester.tap(find.byType(Checkbox).last);
    // Rebuild the widget with the new item.
    await tester.pump();

    // Ensure that the item is no longer on screen.
    expect(find.text('hi'), findsNothing);
  });
}