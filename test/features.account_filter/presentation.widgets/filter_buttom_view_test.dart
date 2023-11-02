import 'package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart';
import 'package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fos_collection/features/account_filter/domain/entities/mainfiltercategory.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/filter_bottom_view.dart';
import 'package:fos_collection/features/account_filter/presentation/ui/widgets/radio_button_view.dart';

void main() {
  testWidgets('Add and remove a todo', (tester) async {
     List<SubFilterCategory>? items = [
      SubFilterCategory(name: "High")..isSelected=true,
      SubFilterCategory(name: "Medium"),
      SubFilterCategory(name: "Low"),
    ];

     Widget testWidget = MediaQuery(
         data: new MediaQueryData(),
         child: new MaterialApp(home: Scaffold(body:
         FilterBottomView(clearAll: () {  },
             applyFilters: (){}, strApply: '', strClearAll: '',
         )))
     );

    // Build the widget.
    await tester.pumpWidget( testWidget);

     await tester.tap(find.byType(OutlinedButtonWidget).last);
     await tester.tap(find.byType(FilledButtonWidget).last);

    // Rebuild the widget with the new item.
    await tester.pump();

    // Ensure that the item is no longer on screen.
    expect(find.text('hi'), findsNothing);
  });
}