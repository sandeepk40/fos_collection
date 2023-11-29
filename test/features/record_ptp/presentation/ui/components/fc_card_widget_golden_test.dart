import "package:dls/assets/constants.dart";
import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_strings.dart";
// import "package:fos_collection/features/record_ptp/presentation/ui/components/fc_card.dart";
import "package:fos_collection/features/record_ptp/presentation/ui/components/fc_date_component_widget.dart";
import "package:fos_collection/features/record_ptp/presentation/ui/components/fc_text_field_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "FC Card Widget",
    (tester) async {
      builder
        ..addScenario(
          "Card View With Date Component",
          Container(
            margin: EdgeInsets.only(
              left: Constants.kPadding20,
              right: Constants.kPadding20,
              top: Constants.kPadding16,
              bottom: Constants.kPadding40,
            ),
            padding: EdgeInsets.symmetric(
                vertical: Constants.kPadding12,
                horizontal: Constants.kPadding12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  blurRadius: 10.0,
                ),
              ],
            ),
            child: FcDateComponentWidget(
              dateOption: [
                DateTime(2023, 11, 23),
                DateTime(2023, 11, 24),
                DateTime(2023, 11, 25),
                DateTime(2023, 11, 26),
                DateTime(2023, 11, 27),
                DateTime(2023, 11, 28),
                DateTime(2023, 11, 29),
                DateTime(2023, 11, 30)
              ],
              title: kSelectPTPDate,
              onSelected: (value) {},
            ),
          ),
        )
        ..addScenario(
          "Card View with TextField",
          Container(
              margin: EdgeInsets.only(
                left: Constants.kPadding20,
                right: Constants.kPadding20,
                top: Constants.kPadding16,
                bottom: Constants.kPadding40,
              ),
              padding: EdgeInsets.symmetric(
                  vertical: Constants.kPadding12,
                  horizontal: Constants.kPadding12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 10.0,
                  ),
                ],
              ),
              child: FcTextField(
                hintText: "I am a hint text",
                labelText: "First Name",
                helperText: "Supporting Text",
                suffixHelperText: "Verify",
                trailingIcon: Icon(Icons.close),
                leadingIcon: Icon(Icons.search),
                textEditingController: TextEditingController(),
              )),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "fc_card_golden_test");
    },
  );
}
