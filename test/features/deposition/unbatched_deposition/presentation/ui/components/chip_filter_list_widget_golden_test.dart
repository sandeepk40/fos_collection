import "package:dls/assets/constants.dart";
import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/collection_enums.dart";
import "package:fos_collection/core/constants/app_strings.dart";
import "package:fos_collection/core/extensions/enum_extensions.dart";
import "package:fos_collection/features/deposition/unbatched_deposition/presentation/ui/components/chip_filter_list_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  testGoldens(
    "Chip filter list widget Test",
    (tester) async {
      builder
        ..addScenario(
          "Chip filter list",
          Padding(
            padding: const EdgeInsets.only(
                top: Constants.kPadding16,
                left: Constants.kPadding8,
                right: Constants.kPadding8),
            child: CustomChipFilterListWidget(
              onChipSelectionCallback: (val) {},
              defaultSelection: kCash,
              chipFilterOption: DepositionChipFilterType.values
                  .map((e) => e.name.capitalize())
                  .toList(),
            ),
          ),
        );
      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "chip_filter_list_widget_golden_test");
    },
  );
}
