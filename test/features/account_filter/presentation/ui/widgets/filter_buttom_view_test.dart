import "package:dls/widgets/buttons/filled_buttons/filled_button_widget.dart";
import "package:dls/widgets/buttons/outlined_buttons/outlined_button_widget.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/accounts/account_filter/presentation/ui/widgets/filter_bottom_view.dart";

void main() {
  testWidgets("Add and remove a todo", (tester) async {
    Widget testWidget = MediaQuery(
        data: MediaQueryData(),
        child: MaterialApp(
            home: Scaffold(
                body: FilterBottomView(
          clearAll: () {},
          applyFilters: () {},
          strApply: "",
          strClearAll: "",
          disabled: false,
        ))));

    // Build the widget.
    await tester.pumpWidget(testWidget);

    await tester.tap(find.byType(OutlinedButtonWidget).last);
    await tester.tap(find.byType(FilledButtonWidget).last);

    // Rebuild the widget with the new item.
    await tester.pump();

    // Ensure that the item is no longer on screen.
    expect(find.text("hi"), findsNothing);
  });
}
