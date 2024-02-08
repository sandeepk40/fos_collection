import "dart:collection";
import "package:dls/assets/constants.dart";
import "package:dls/colors/app_color.dart";
import "package:dls/colors/app_theme_context_extension.dart";
import "package:flutter/material.dart";

import "../../../../../core/extensions/collection_localization_extension.dart";
import "../../../domain/entities/roll_rate_entity.dart";

class RollRateTableWidget extends StatelessWidget {
  List<RollRateEntity> tableData;

  RollRateTableWidget({required this.tableData});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      color: Colors.white,
      child: Container(
        padding: const EdgeInsets.only(
            left: Constants.kPadding12, right: Constants.kPadding12),
        child: Table(
            textBaseline: TextBaseline.alphabetic,
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            children: _getTableRows(context)),
      ),
    );
  }

  List<TableRow> _getTableRows(BuildContext context) {
    late List<TableRow> tableRows = [];
    _getRollRateDetails(context, tableData).forEach((key, value) {
      tableRows.add(_buildTableRow(context, key, value));
      List<Widget> dividers = [];
      dividers.add(VerticalDividerWidget());
      for (var element in value) {
        dividers.add(VerticalDividerWidget());
      }
      tableRows.add(TableRow(children: dividers));
    });
    return tableRows;
  }
}

TableRow _buildTableRow(
    BuildContext context, String key, List<RollRateTableCell> values) {
  List<Widget> tableCells = [];
  bool isHeader = false;

  FontWeight fontWeight(RollRateTableCell value) {
    if (value.isBoldText ?? false) {
      return FontWeight.bold;
    } else {
      return FontWeight.w300;
    }
  }

  for (var value in values) {
    isHeader = value.isHeader ?? false;
    tableCells.add(Padding(
      padding: const EdgeInsets.all(Constants.kPadding12),
      child: Text(value.cellText,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: fontWeight(value),
                color: value.textColor ??
                    context.getColor(value.isHeader ?? false
                        ? AppColor.primary_black
                        : AppColor.primary_dark_grey),
              )),
    ));
  }
  return TableRow(
    children: [
      Padding(
        padding: const EdgeInsets.all(Constants.kPadding12),
        child: Text(key,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: context.getColor(AppColor.primary_black),
                )),
      ),
      ...tableCells
    ],
  );
}

LinkedHashMap<String, List<RollRateTableCell>> _getRollRateDetails(
    BuildContext context, List<RollRateEntity> tableData) {
  LinkedHashMap<String, List<RollRateTableCell>> data = LinkedHashMap();
  data[context.collectionCommonLocalization.parameters] = [
    RollRateTableCell(
        cellText: context.collectionCommonLocalization.noOfCases,
        isHeader: true),
    RollRateTableCell(
        cellText: context.collectionCommonLocalization.percentage,
        isHeader: true),
  ];

  for (var rowData in tableData) {
    data["${rowData.parameter}"] = [
      RollRateTableCell(cellText: "${rowData.noOfContracts}", isBoldText: true),
      RollRateTableCell(
          cellText: "${rowData.percentage.toStringAsFixed(0)}%",
          isBoldText: true),
    ];
  }
  return data;
}

class VerticalDividerWidget extends StatelessWidget {
  VerticalDividerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Constants.kSize12,
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: context.getColor(
              AppColor.primary_light_grey1,
            ),
          ),
        ),
      ),
    );
  }
}

class RollRateTableCell {
  final Color? textColor;
  final String cellText;
  final bool? isBoldText;
  final bool? isHeader;

  RollRateTableCell(
      {this.textColor, required this.cellText, this.isBoldText, this.isHeader});

  RollRateTableCell copyWith({void Function(BuildContext)? onTap}) {
    return RollRateTableCell(
        cellText: cellText,
        textColor: textColor,
        isBoldText: isBoldText,
        isHeader: isHeader);
  }
}
