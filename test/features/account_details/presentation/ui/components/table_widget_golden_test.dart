import "dart:collection";

import "package:dls/theme/app_theme.dart";
import "package:flutter/material.dart";
import "package:flutter_test/flutter_test.dart";
import "package:fos_collection/core/constants/app_colors.dart";
import "package:fos_collection/features/account_details/presentation/ui/components/table_widget.dart"
    as tableWidget;
import "package:golden_toolkit/golden_toolkit.dart";

void main() {
  var builder;

  setUp(
    () => {builder = GoldenBuilder.grid(columns: 3, widthToHeightRatio: 1)},
  );

  LinkedHashMap<String, List<tableWidget.TableCell>> tableData =
      LinkedHashMap();
  tableData["Key1"] = [tableWidget.TableCell(cellText: "Value1")];
  tableData["Key2"] = [tableWidget.TableCell(cellText: "Value2")];
  tableData["Key3"] = [tableWidget.TableCell(cellText: "Value3")];

  LinkedHashMap<String, List<tableWidget.TableCell>> tableData1 =
      LinkedHashMap();
  tableData1["Header1"] = [
    tableWidget.TableCell(cellText: "Header2", isHeader: true)
  ];
  tableData1["Key1"] = [
    tableWidget.TableCell(cellText: "Value1"),
  ];
  tableData1["Key2"] = [
    tableWidget.TableCell(cellText: "Value1"),
  ];
  tableData1["Key3"] = [tableWidget.TableCell(cellText: "Value1")];

  LinkedHashMap<String, List<tableWidget.TableCell>> tableData2 =
      LinkedHashMap();
  tableData1["Header1"] = [tableWidget.TableCell(cellText: "Header2")];
  tableData2["Key1"] = [tableWidget.TableCell(cellText: "Value1")];
  tableData2["Key2"] = [
    tableWidget.TableCell(
      cellText: "Value2",
      textColor: kHighRiskColor,
    )
  ];
  tableData2["Key3"] = [tableWidget.TableCell(cellText: "Value3")];

  LinkedHashMap<String, List<tableWidget.TableCell>> tableData3 =
      LinkedHashMap();

  tableData3["Key1"] = [tableWidget.TableCell(cellText: "Value1")];
  tableData3["Key2"] = [tableWidget.TableCell(cellText: "Value2")];
  tableData3["Key3"] = [
    tableWidget.TableCell(cellText: "Value3", isHyperLink: true)
  ];

  testGoldens(
    "TableWidget Golden Test",
    (tester) async {
      builder
        ..addScenario("Table with normal rows",
            Expanded(child: tableWidget.TableWidget(keyValueHash: tableData)))
        ..addScenario("Table with header",
            Expanded(child: tableWidget.TableWidget(keyValueHash: tableData1)))
        ..addScenario("Table with custom row text color",
            Expanded(child: tableWidget.TableWidget(keyValueHash: tableData2)))
        ..addScenario("Table with hyperlink row text",
            Expanded(child: tableWidget.TableWidget(keyValueHash: tableData3)));

      await tester.pumpWidgetBuilder(builder.build(),
          wrapper: materialAppWrapper(
            theme: AppTheme.lightTheme,
          ));
      await screenMatchesGolden(tester, "table_widget_golden_test");
    },
  );
}
