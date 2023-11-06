import "dart:collection";

import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart";
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 1, widthToHeightRatio: 1)},
  );

  LinkedHashMap<String, String> tableData = LinkedHashMap();
  tableData["Key1"] = "Value1";
  tableData["Key2"] = "Value2";
  tableData["Key3"] = "Value3";

  testGoldens(
    "TableWidget Golden Test",
    (tester) async {
      builder
        .addScenario(
            "Table",
            SizedBox(
              height: 250,
              child: TableWidget(keyValueHash: tableData),
            ));

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "table_widget_golden_test");
    },
  );
}
