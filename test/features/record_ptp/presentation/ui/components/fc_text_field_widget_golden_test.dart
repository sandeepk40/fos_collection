import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/record_ptp/presentation/ui/components/fc_text_field_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 3, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Basic Outlined text field ",
    (tester) async {
      builder
        ..addScenario(
            "Empty text",
            FcTextField(
              hintText: "I am a hint text",
              labelText: "Name",
              textEditingController: TextEditingController(),
            ))
        ..addScenario(
            "With Verify button",
            FcTextField(
              hintText: "I am a hint text",
              labelText: "First Name",
              helperText: "Supporting Text",
              suffixHelperText: "Verify",
              trailingIcon: Icon(Icons.close),
              leadingIcon: Icon(Icons.search),
              textEditingController: TextEditingController(),
            ))
        ..addScenario(
          "With Supporting Disabled",
          FcTextField(
            hintText: "I am a hint text",
            labelText: "First Name",
            inputText: "Input Text",
            helperText: "Supporting Text",
            trailingIcon: Icon(Icons.close),
            leadingIcon: Icon(Icons.search),
            editEnabled: false,
            textEditingController: TextEditingController(),
          ),
        )
        ..addScenario(
            "With error",
            FcTextField(
              hintText: "I am a hint text",
              labelText: "First Name",
              inputText: "Input Text",
              helperText: "Error Text",
              helperIconData: Icons.error,
              trailingIcon: Icon(Icons.close),
              leadingIcon: Icon(Icons.search),
              isError: true,
              textEditingController: TextEditingController(),
            ))
        ..addScenario(
            "With error",
            FcTextField(
              isMandatory: true,
              readOnly: true,
              editEnabled: false,
              disabledBackgroundWhite: true,
              hintText: "I am a hint text",
              labelText: "Choose Address",
              helperIconData: Icons.error,
              trailingIcon: Icon(Icons.close),
              leadingIcon: Icon(Icons.search),
              isError: true,
              textEditingController: TextEditingController(),
            ));

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(
          tester, "fc_text_field_widget_golden_test");
    },
  );
}
