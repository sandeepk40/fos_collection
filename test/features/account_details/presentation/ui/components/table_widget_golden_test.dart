import "dart:collection";

import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_colors.dart";
import "package:fos_collection/features/accounts/account_details/presentation/ui/components/table_widget.dart"
    as table_widget;
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  late GoldenBuilder builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 3, widthToHeightRatio: 1)},
  );

  LinkedHashMap<String, List<table_widget.TableCell>> tableData =
      LinkedHashMap();
  tableData["Key1"] = [table_widget.TableCell(cellText: "Value1")];
  tableData["Key2"] = [table_widget.TableCell(cellText: "Value2")];
  tableData["Key3"] = [table_widget.TableCell(cellText: "Value3")];

  LinkedHashMap<String, List<table_widget.TableCell>> tableData1 =
      LinkedHashMap();
  tableData1["Header1"] = [
    table_widget.TableCell(cellText: "Header2", isHeader: true)
  ];
  tableData1["Key1"] = [
    table_widget.TableCell(cellText: "Value1"),
  ];
  tableData1["Key2"] = [
    table_widget.TableCell(cellText: "Value1"),
  ];
  tableData1["Key3"] = [table_widget.TableCell(cellText: "Value1")];

  LinkedHashMap<String, List<table_widget.TableCell>> tableData2 =
      LinkedHashMap();
  tableData1["Header1"] = [table_widget.TableCell(cellText: "Header2")];
  tableData2["Key1"] = [table_widget.TableCell(cellText: "Value1")];
  tableData2["Key2"] = [
    table_widget.TableCell(
      cellText: "Value2",
      textColor: kHighRiskColor,
    )
  ];
  tableData2["Key3"] = [table_widget.TableCell(cellText: "Value3")];

  LinkedHashMap<String, List<table_widget.TableCell>> tableData3 =
      LinkedHashMap();

  tableData3["Key1"] = [table_widget.TableCell(cellText: "Value1")];
  tableData3["Key2"] = [table_widget.TableCell(cellText: "Value2")];
  tableData3["Key3"] = [
    table_widget.TableCell(cellText: "Value3", isHyperLink: true)
  ];

  testGoldens(
    "TableWidget Golden Test",
    (tester) async {
      builder
        ..addScenario("Table with normal rows",
            Expanded(child: table_widget.TableWidget(keyValueHash: tableData)))
        ..addScenario("Table with header",
            Expanded(child: table_widget.TableWidget(keyValueHash: tableData1)))
        ..addScenario("Table with custom row text color",
            Expanded(child: table_widget.TableWidget(keyValueHash: tableData2)))
        ..addScenario(
            "Table with hyperlink row text",
            Expanded(
                child: table_widget.TableWidget(keyValueHash: tableData3)));

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "table_widget_golden_test");
    },
  );
}
